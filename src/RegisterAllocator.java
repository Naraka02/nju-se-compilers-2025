import org.bytedeco.llvm.LLVM.*;
import java.util.*;
import static org.bytedeco.llvm.global.LLVM.*;

public class RegisterAllocator {
    public static String[] getRegisterPool() {
        return registerPool;
    }

    private static class LiveInterval {
        int start;
        int end;
        String register;
        String variable;

        public LiveInterval(int start, int end, String register, String variable) {
            this.start = start;
            this.end = end;
            this.register = register;
            this.variable = variable;
        }
    }

    private static final String[] registerPool = {
            "t3", "t4", "s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7",
            "s8", "s9", "s10", "s11", "a0", "a1", "a2", "a3", "a4", "a5",
            "a6", "a7", "t5", "t6"
    };

    private int stackOffset = 0;
    private static final int NUM_REGISTERS = registerPool.length;
    private final List<LiveInterval> active = new ArrayList<>();
    private final List<LiveInterval> intervals = new ArrayList<>();
    private final Deque<String> freeRegisters = new ArrayDeque<>(List.of(registerPool));

    private final Map<LLVMBasicBlockRef, int[]> dfsTree = new HashMap<>();
    private int dfsTime = 0;

    public void scanLifetime(LLVMValueRef func) {
        Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = buildCFG(func);
        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(func);
        dfs(entry, cfg);

        for (LLVMBasicBlockRef bb : dfsTree.keySet()) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int start = dfsTree.get(bb)[0];
                int end = dfsTree.get(bb)[1];
                String variable = LLVMGetValueName(inst).getString();
                intervals.add(new LiveInterval(start, end, null, variable));
            }
        }
    }

    private void dfs(LLVMBasicBlockRef bb, Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg) {
        if (dfsTree.containsKey(bb)) return;

        int[] range = new int[2];
        range[0] = dfsTime++; // Start time
        dfsTree.put(bb, range);

        for (LLVMBasicBlockRef succ : cfg.getOrDefault(bb, Collections.emptyList())) {
            dfs(succ, cfg);
        }

        range[1] = dfsTime++; // End time
    }

    private Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> buildCFG(LLVMValueRef func) {
        Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = new HashMap<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            List<LLVMBasicBlockRef> successors = new ArrayList<>();
            LLVMValueRef terminator = LLVMGetLastInstruction(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succBB = LLVMGetSuccessor(terminator, i);
                    successors.add(succBB);
                }
            }
            cfg.put(bb, successors);
        }
        return cfg;
    }

    public int allocate() {
        intervals.sort(Comparator.comparingInt(i -> i.start));
        for (LiveInterval interval : intervals) {
            expireOldIntervals(interval);
            if (active.size() == NUM_REGISTERS) {
                spillAtInterval(interval);
            } else {
                interval.register = freeRegisters.poll();
                active.add(interval);
                active.sort(Comparator.comparingInt(i -> i.end));
            }
        }
        return (stackOffset + 15) / 16 * 16;
    }

    private void expireOldIntervals(LiveInterval interval) {
        Iterator<LiveInterval> iterator = active.iterator();
        while (iterator.hasNext()) {
            LiveInterval activeInterval = iterator.next();
            if (activeInterval.end >= interval.start) {
                break;
            }
            freeRegisters.push(activeInterval.register);
            iterator.remove();
        }
    }

    private void spillAtInterval(LiveInterval interval) {
        LiveInterval spilled = active.get(active.size() - 1);
        if (spilled.end > interval.end) {
            interval.register = spilled.register;
            spilled.register = String.format("%d(sp)", stackOffset);
            stackOffset += 4;
            active.remove(spilled);
            active.add(interval);
            active.sort(Comparator.comparingInt(i -> i.end));
        } else {
            interval.register = String.format("%d(sp)", stackOffset);
            stackOffset += 4;
        }
    }

    public String getRegister(String name) {
        for (LiveInterval interval : intervals) {
            if (interval.variable.equals(name)) {
                return interval.register;
            }
        }
        return name;
    }
}