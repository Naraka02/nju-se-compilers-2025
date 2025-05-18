import org.bytedeco.llvm.LLVM.*;
import java.util.*;
import java.util.stream.Collectors;

import static org.bytedeco.llvm.global.LLVM.*;

public class RegisterAllocator {
    public static String[] getRegisterPool() {
        String[] allRegisters = new String[CALLER_SAVED.length + CALLEE_SAVED.length];
        System.arraycopy(CALLER_SAVED, 0, allRegisters, 0, CALLER_SAVED.length);
        System.arraycopy(CALLEE_SAVED, 0, allRegisters, CALLER_SAVED.length, CALLEE_SAVED.length);
        return allRegisters;
    }

    private static class LiveInterval implements Comparable<LiveInterval> {
        int start;
        int end;
        String register;
        final String variable;

        public LiveInterval(int start, int end, String variable) {
            this.start = start;
            this.end = end;
            this.variable = variable;
        }

        @Override
        public int compareTo(LiveInterval o) {
            return Integer.compare(this.end, o.end);
        }
    }

    private static final String[] CALLEE_SAVED = {"s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7", "s8", "s9", "s10", "s11"};
    private static final String[] CALLER_SAVED = {"t3", "t4", "t5", "t6", "a0", "a1", "a2", "a3", "a4", "a5", "a6", "a7"};

    private int stackOffset = 0;
    private final List<LiveInterval> active = new ArrayList<>();
    private final Map<String, LiveInterval> varIntervals = new LinkedHashMap<>();
    private final Deque<String> freeRegisters = new ArrayDeque<>();
    private final Set<String> reservedRegs = new HashSet<>();

    public RegisterAllocator() {
        initializeRegisters();
    }

    private void initializeRegisters() {
        Collections.addAll(freeRegisters, CALLER_SAVED);
        Collections.addAll(reservedRegs, CALLEE_SAVED);
        freeRegisters.addAll(reservedRegs); // 初始时全部可用
    }

    public void scanLifetime(LLVMValueRef func) {
        // 阶段1: 构建控制流图
        Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = buildCFG(func);

        // 阶段2: 数据流分析
        Map<LLVMBasicBlockRef, Set<String>> useMap = new HashMap<>();
        Map<LLVMBasicBlockRef, Set<String>> defMap = new HashMap<>();
        computeUseDefSets(func, useMap, defMap);

        Map<LLVMBasicBlockRef, Set<String>> inMap = new HashMap<>();
        Map<LLVMBasicBlockRef, Set<String>> outMap = new HashMap<>();
        computeLiveness(cfg, useMap, defMap, inMap, outMap);

        // 阶段3: 构建活跃区间
        buildLiveIntervals(func, inMap, outMap);
    }

    private Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> buildCFG(LLVMValueRef func) {
        Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = new HashMap<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            List<LLVMBasicBlockRef> successors = new ArrayList<>();
            LLVMValueRef terminator = LLVMGetLastInstruction(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    successors.add(LLVMGetSuccessor(terminator, i));
                }
            }
            cfg.put(bb, successors);
        }
        return cfg;
    }

    private void computeUseDefSets(LLVMValueRef func,
                                   Map<LLVMBasicBlockRef, Set<String>> useMap,
                                   Map<LLVMBasicBlockRef, Set<String>> defMap) {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            Set<String> bbDef = new HashSet<>();
            Set<String> bbUse = new HashSet<>();

            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                // 处理PHI节点特殊逻辑
                if (LLVMGetInstructionOpcode(inst) == LLVMPHI) {
                    handlePhiNode(inst, bbDef, bbUse);
                    continue;
                }

                // 收集使用变量
                for (int i = 0; i < LLVMGetNumOperands(inst); i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    String varName = getVariableName(operand);
                    if (varName != null && !bbDef.contains(varName)) {
                        bbUse.add(varName);
                    }
                }

                // 收集定义变量
                String defVar = getDefVariable(inst);
                if (defVar != null) {
                    bbDef.add(defVar);
                }
            }

            useMap.put(bb, bbUse);
            defMap.put(bb, bbDef);
        }
    }

    private void handlePhiNode(LLVMValueRef phiInst, Set<String> def, Set<String> use) {
        String phiVar = LLVMGetValueName(phiInst).getString();
        def.add(phiVar);

        int numIncoming = LLVMCountIncoming(phiInst);
        for (int i = 0; i < numIncoming; i++) {
            LLVMValueRef val = LLVMGetIncomingValue(phiInst, i);
            String incomingVar = getVariableName(val);
            if (incomingVar != null && !def.contains(incomingVar)) {
                use.add(incomingVar);
            }
        }
    }

    private void computeLiveness(Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg,
                                 Map<LLVMBasicBlockRef, Set<String>> useMap,
                                 Map<LLVMBasicBlockRef, Set<String>> defMap,
                                 Map<LLVMBasicBlockRef, Set<String>> inMap,
                                 Map<LLVMBasicBlockRef, Set<String>> outMap) {
        // 初始化集合
        cfg.keySet().forEach(bb -> {
            inMap.put(bb, new HashSet<>());
            outMap.put(bb, new HashSet<>());
        });

        boolean changed;
        do {
            changed = false;
            for (LLVMBasicBlockRef bb : cfg.keySet()) {
                Set<String> newOut = new HashSet<>();
                for (LLVMBasicBlockRef succ : cfg.get(bb)) {
                    newOut.addAll(inMap.get(succ));
                }

                Set<String> newIn = new HashSet<>(useMap.get(bb));
                newIn.addAll(newOut.stream()
                        .filter(var -> !defMap.get(bb).contains(var))
                        .collect(Collectors.toSet()));

                if (!newIn.equals(inMap.get(bb)) || !newOut.equals(outMap.get(bb))) {
                    inMap.put(bb, newIn);
                    outMap.put(bb, newOut);
                    changed = true;
                }
            }
        } while (changed);
    }

    private void buildLiveIntervals(LLVMValueRef func,
                                    Map<LLVMBasicBlockRef, Set<String>> inMap,
                                    Map<LLVMBasicBlockRef, Set<String>> outMap) {
        Map<LLVMBasicBlockRef, Integer> bbEndIndices = new HashMap<>();
        int index = 1;

        // 第一次遍历：记录指令位置
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            int start = index;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                index++;
            }
            bbEndIndices.put(bb, index - 1);
        }

        // 第二次遍历：构建活跃区间
        index = 1;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                handleInstruction(inst, index);
                index++;
            }

            // 处理基本块出口活跃变量
            for (String liveVar : outMap.get(bb)) {
                LiveInterval interval = varIntervals.get(liveVar);
                if (interval != null) {
                    interval.end = Math.max(interval.end, bbEndIndices.get(bb));
                }
            }
        }
    }

    private void handleInstruction(LLVMValueRef inst, int pos) {
        // 处理定义点
        String defVar = getDefVariable(inst);
        if (defVar != null) {
            varIntervals.computeIfAbsent(defVar, k -> new LiveInterval(pos, pos, defVar)).start = pos;
        }

        // 处理使用点
        for (int i = 0; i < LLVMGetNumOperands(inst); i++) {
            LLVMValueRef operand = LLVMGetOperand(inst, i);
            String useVar = getVariableName(operand);
            if (useVar != null) {
                varIntervals.computeIfAbsent(useVar, k -> new LiveInterval(pos, pos, useVar)).end = pos;
            }
        }
    }

    public int allocate() {
        // 保存被调用者保存寄存器
        int calleeSavedSpace = reserveCalleeSavedRegs();

        // 排序并分配寄存器
        List<LiveInterval> intervals = new ArrayList<>(varIntervals.values());
        intervals.sort(Comparator.comparingInt(i -> i.start));

        for (LiveInterval interval : intervals) {
            expireOldIntervals(interval.start);

            if (freeRegisters.isEmpty()) {
                spillInterval(interval);
            } else {
                interval.register = freeRegisters.poll();
                active.add(interval);
                Collections.sort(active);
            }
        }

        // 计算总栈空间（16字节对齐）
        int totalStack = stackOffset + calleeSavedSpace;
        return (totalStack + 15) & ~15;
    }

    private int reserveCalleeSavedRegs() {
        int count = 0;
        Iterator<String> it = freeRegisters.iterator();
        while (it.hasNext()) {
            String reg = it.next();
            if (reservedRegs.contains(reg)) {
                it.remove();
                count++;
            }
        }
        return count * 4; // 每个寄存器占4字节
    }

    private void expireOldIntervals(int currentPos) {
        Iterator<LiveInterval> it = active.iterator();
        while (it.hasNext()) {
            LiveInterval interval = it.next();
            if (interval.end >= currentPos) break;

            freeRegisters.add(interval.register);
            it.remove();
        }
    }

    private void spillInterval(LiveInterval interval) {
        // 选择最早结束的区间进行溢出
        LiveInterval spill = Collections.max(active);
        if (spill.end > interval.end) {
            interval.register = spill.register;
            spill.register = String.format("%d(sp)", stackOffset);
        } else {
            interval.register = String.format("%d(sp)", stackOffset);
        }
        stackOffset += 4;
        active.remove(spill);
        active.add(interval);
        Collections.sort(active);
    }

    public String getRegister(String variable) {
        LiveInterval interval = varIntervals.get(variable);
        return (interval != null && interval.register != null) ? interval.register : variable;
    }

    // 辅助方法
    private static String getVariableName(LLVMValueRef value) {
        if (LLVMIsAInstruction(value) != null || LLVMIsAArgument(value) != null) {
            String name = LLVMGetValueName(value).getString();
            return name.isEmpty() ? null : name;
        }
        return null;
    }

    private static String getDefVariable(LLVMValueRef inst) {
        int opcode = LLVMGetInstructionOpcode(inst);
        if (opcode == LLVMPHI || opcode == LLVMAlloca || opcode == LLVMLoad ||
                opcode == LLVMAdd || opcode == LLVMSub || opcode == LLVMMul) {
            return LLVMGetValueName(inst).getString();
        }
        return null;
    }
}