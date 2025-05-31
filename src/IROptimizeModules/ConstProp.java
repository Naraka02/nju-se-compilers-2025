package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class ConstProp {
    private final LLVMValueRef mainFunc;
    Map<LLVMValueRef, Map<String, Value>> in = new HashMap<>();
    Map<LLVMValueRef, Map<String, Value>> out = new HashMap<>();
    Map<LLVMValueRef, Set<LLVMValueRef>> predecessors = new HashMap<>();
    Map<LLVMValueRef, Set<LLVMValueRef>> successors = new HashMap<>();
    Map<LLVMBasicBlockRef, Set<LLVMBasicBlockRef>> cfg = new HashMap<>();
    Map<LLVMValueRef, Map<String, Integer>> firstVals = new HashMap<>();
    private boolean optimized = false;

    // 存储循环头和对应的条件指令
    private final Map<LLVMBasicBlockRef, LLVMValueRef> loopConditionMap = new HashMap<>();
    // 存储要删除的循环头
    private final Set<LLVMBasicBlockRef> deadLoops = new HashSet<>();

    public boolean isOptimized() {
        return optimized;
    }

    public ConstProp(LLVMValueRef mainFunc) {
        this.mainFunc = mainFunc;
    }

    static class Value {
        int constant;
        static Value UNDEF = new Value();
        static Value NAC = new Value();

        static Value getUNDEF() {
            return UNDEF;
        }
        static Value getNAC() {
            return NAC;
        }
        int getConstant() {
            return constant;
        }
        boolean isNAC() {
            return this == NAC;
        }
        boolean isUNDEF() {
            return this == UNDEF;
        }
        boolean isConst() {
            return this != UNDEF && this != NAC;
        }
        Value(int constant) {
            this.constant = constant;
        }
        Value() {
            this.constant = 0;
        }
        @Override
        public boolean equals(Object obj) {
            if (!(obj instanceof Value)) return false;
            Value other = (Value) obj;
            if (this == UNDEF || this == NAC || other == UNDEF || other == NAC) {
                return this == other;
            }
            return this.constant == other.constant;
        }
    }

    public void run() {
        initialize();
        buildCFG();
        identifyLoops(); // 识别循环结构
        constProp();
        removeDeadLoops(); // 删除无效循环
    }

    private void initialize() {
        optimized = false;
        in.clear();
        out.clear();
        predecessors.clear();
        successors.clear();
        cfg.clear();
        firstVals.clear();
        loopConditionMap.clear();
        deadLoops.clear();
    }

    // 新增：识别循环结构
    private void identifyLoops() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;

            int numSuccessors = LLVMGetNumSuccessors(terminator);
            for (int i = 0; i < numSuccessors; i++) {
                LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);

                // 检查是否是回边（后继支配前驱）
                if (isReachable(succ, bb)) {
                    // 记录循环头和对应的条件指令
                    loopConditionMap.put(succ, terminator);
                }
            }
        }
    }

    // 新增：检查从start到end是否可达
    private boolean isReachable(LLVMBasicBlockRef start, LLVMBasicBlockRef end) {
        Set<LLVMBasicBlockRef> visited = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(start);

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef current = queue.poll();
            if (current == end) return true;
            if (visited.contains(current)) continue;
            visited.add(current);

            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(current);
            if (terminator == null) continue;

            int numSuccessors = LLVMGetNumSuccessors(terminator);
            for (int i = 0; i < numSuccessors; i++) {
                LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                if (!visited.contains(succ)) {
                    queue.add(succ);
                }
            }
        }

        return false;
    }

    public void checkInOut() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                System.out.println("Instruction: " + LLVMPrintValueToString(inst).getString());
                Map<String, Value> inVals = in.get(inst);
                Map<String, Value> outVals = out.get(inst);
                for (String var : inVals.keySet()) {
                    Value val = inVals.get(var);
                    System.out.println("  In: " + var + " = " + (val.isUNDEF() ? "UNDEF" : val.isNAC() ? "NAC" : val.getConstant()));
                }
                for (String var : outVals.keySet()) {
                    Value val = outVals.get(var);
                    System.out.println("  Out: " + var + " = " + (val.isUNDEF() ? "UNDEF" : val.isNAC() ? "NAC" : val.getConstant()));
                }
            }
        }
    }

    private void constProp() {
        buildCFG();
        Queue<LLVMValueRef> worklist = new LinkedList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int numOperands = LLVMGetNumOperands(inst);
                Map<String, Value> inVals = new HashMap<>();
                Map<String, Value> outVals = new HashMap<>();
                String instName = LLVMGetValueName(inst).getString();
                if (!instName.isEmpty()) {
                    inVals.put(instName, Value.getUNDEF());
                    outVals.put(instName, Value.getUNDEF());
                }
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    String operandName = LLVMGetValueName(operand).getString();
                    if (!operandName.isEmpty() && LLVMIsABasicBlock(operand) == null) {
                        inVals.put(operandName, Value.getUNDEF());
                        outVals.put(operandName, Value.getUNDEF());
                    }
                }
                in.put(inst, inVals);
                out.put(inst, outVals);
                worklist.add(inst);
            }
        }

        while (!worklist.isEmpty()) {
            LLVMValueRef inst = worklist.poll();
            Map<String, Value> oldOut = out.get(inst);
            String instName = LLVMGetValueName(inst).getString();

            Map<String, Value> newIn = new HashMap<>();
            if (predecessors.get(inst) == null) {
                newIn = in.get(inst);
            } else {
                for (LLVMValueRef pred : predecessors.get(inst)) {
                    Map<String, Value> predOut = out.get(pred);
                    for (String var : predOut.keySet()) {
                        if (!newIn.containsKey(var)) {
                            newIn.put(var, predOut.get(var));
                        }
                        newIn.put(var, meet(newIn.get(var), predOut.get(var)));
                        if (!firstVals.containsKey(inst)) {
                            firstVals.put(inst, new HashMap<>());
                        }
                        if (!firstVals.get(inst).containsKey(var)) {
                            if (newIn.get(var).isConst()) {
                                firstVals.get(inst).put(var, newIn.get(var).getConstant());
                            }
                        }
                    }
                }
            }
            if (!instName.isEmpty() && !newIn.containsKey(instName)) {
                newIn.put(instName, Value.getUNDEF());
            }
            Map<String, Value> newOut = transfer(inst, newIn);

            out.put(inst, newOut);
            in.put(inst, newIn);

            boolean changed = false;
            for (String var : newOut.keySet()) {
                Value oldValue = oldOut.get(var);
                Value newValue = newOut.get(var);
                if (oldValue == null || newValue == null) {
                    changed = true;
                    break;
                }
                if ((oldValue.isUNDEF() && newValue.isUNDEF())
                        || (oldValue.isNAC() && newValue.isNAC())) {
                    continue;
                }
                if (!newOut.get(var).equals(oldOut.get(var))) {
                    changed = true;
                    break;
                }
            }
            if (changed) {
                for (LLVMValueRef succ : successors.getOrDefault(inst, Collections.emptySet())) {
                    if (!worklist.contains(succ)) {
                        worklist.add(succ);
                    }
                }
            }
        }

        replaceConstants();
    }

    // 新增：删除无效的while循环
    private void removeDeadLoops() {
        for (Map.Entry<LLVMBasicBlockRef, LLVMValueRef> entry : loopConditionMap.entrySet()) {
            LLVMBasicBlockRef header = entry.getKey();
            LLVMValueRef branch = entry.getValue();

            if (LLVMGetNumOperands(branch) == 3) { // 条件分支
                LLVMValueRef cond = LLVMGetOperand(branch, 0);
                String condName = LLVMGetValueName(cond).getString();

                // 检查条件是否为常量false
                boolean isFalse = false;

                // 情况1：条件本身是常量0
                if (LLVMIsAConstantInt(cond) != null) {
                    long condValue = LLVMConstIntGetZExtValue(cond);
                    if (condValue == 0) {
                        isFalse = true;
                    }
                }
                // 情况2：条件变量被传播为常量0
                else if (condName != null && !condName.isEmpty()) {
                    for (LLVMValueRef inst : getInstructions(header)) {
                        if (in.get(inst) != null && in.get(inst).containsKey(condName)) {
                            Value val = in.get(inst).get(condName);
                            if (val.isConst() && val.getConstant() == 0) {
                                isFalse = true;
                                break;
                            }
                        }
                    }
                }

                if (isFalse) {
                    deadLoops.add(header);
                }
            }
        }

        // 删除标记为无效的循环
        for (LLVMBasicBlockRef header : deadLoops) {
            removeLoop(header);
            optimized = true;
        }
    }

    // 新增：删除循环及其相关块
    private void removeLoop(LLVMBasicBlockRef header) {
        // 1. 获取前驱块（循环前导块）
        LLVMBasicBlockRef preheader = null;
        for (LLVMBasicBlockRef pred : getPredecessors(header)) {
            if (!cfg.get(header).contains(pred)) {
                preheader = pred;
                break;
            }
        }

        if (preheader == null) return;

        // 2. 获取后继块（循环退出块）
        LLVMBasicBlockRef exitBlock = null;
        LLVMValueRef headerBranch = LLVMGetBasicBlockTerminator(header);
        if (LLVMGetNumOperands(headerBranch) == 3) {
            exitBlock = LLVMGetSuccessor(headerBranch, 1); // 假设false分支是退出块
        }

        if (exitBlock == null) return;

        // 3. 修改前导块的分支指令
        LLVMValueRef preheaderBranch = LLVMGetBasicBlockTerminator(preheader);
        if (preheaderBranch != null) {
            LLVMInstructionEraseFromParent(preheaderBranch);
        }

        LLVMBuilderRef builder = LLVMCreateBuilder();
        LLVMPositionBuilderAtEnd(builder, preheader);
        LLVMBuildBr(builder, exitBlock);
        LLVMDisposeBuilder(builder);

        // 4. 删除循环体内的所有指令（安全删除）
        Set<LLVMBasicBlockRef> loopBlocks = cfg.get(header);
        for (LLVMBasicBlockRef block : loopBlocks) {
            // 跳过头部块，因为它已被重定向
            if (block == header) continue;

            // 删除块内所有指令
            LLVMValueRef inst = LLVMGetFirstInstruction(block);
            while (inst != null) {
                LLVMValueRef next = LLVMGetNextInstruction(inst);
                LLVMInstructionEraseFromParent(inst);
                inst = next;
            }
        }
    }

    // 新增：获取基本块的前驱
    private Set<LLVMBasicBlockRef> getPredecessors(LLVMBasicBlockRef bb) {
        Set<LLVMBasicBlockRef> preds = new HashSet<>();
        for (LLVMBasicBlockRef pred = LLVMGetFirstBasicBlock(mainFunc); pred != null; pred = LLVMGetNextBasicBlock(pred)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(pred);
            if (terminator == null) continue;

            int numSuccessors = LLVMGetNumSuccessors(terminator);
            for (int i = 0; i < numSuccessors; i++) {
                if (LLVMGetSuccessor(terminator, i) == bb) {
                    preds.add(pred);
                }
            }
        }
        return preds;
    }

    // 新增：获取基本块中的所有指令
    private List<LLVMValueRef> getInstructions(LLVMBasicBlockRef bb) {
        List<LLVMValueRef> instructions = new ArrayList<>();
        LLVMValueRef inst = LLVMGetFirstInstruction(bb);
        while (inst != null) {
            instructions.add(inst);
            inst = LLVMGetNextInstruction(inst);
        }
        return instructions;
    }

    private void replaceConstants() {
        List<LLVMValueRef> toRemove = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                if (opcode == LLVMStore || opcode == LLVMAlloca || opcode == LLVMBr) {
                    continue;
                }
                String instName = LLVMGetValueName(inst).getString();
                if (instName.isEmpty()) {
                    continue;
                }
                Value outVal = out.get(inst).get(instName);

                if (outVal.isConst()) {
                    LLVMValueRef constInst = LLVMConstInt(LLVMTypeOf(inst), outVal.getConstant(), 0);
                    LLVMReplaceAllUsesWith(inst, constInst);
                    toRemove.add(inst);
                }
            }
        }
        for (LLVMValueRef inst : toRemove) {
            optimized = true;
            LLVMInstructionEraseFromParent(inst);
        }
    }

    private Value meet(Value a, Value b) {
        if (a.isConst() && b.isConst()) {
            if (a.getConstant() == b.getConstant()) {
                return a;
            } else {
                return Value.getNAC();
            }
        }
        if (a.isUNDEF()) return b;
        if (b.isUNDEF()) return a;
        return Value.getNAC();
    }

    private Map<String, Value> transfer(LLVMValueRef inst, Map<String, Value> inVals) {
        Map<String, Value> vals = new HashMap<>(inVals);
        LLVMValueRef op1 = LLVMGetOperand(inst, 0);
        LLVMValueRef op2 = LLVMGetOperand(inst, 1);
        String instName = LLVMGetValueName(inst).getString();
        String op1Name = LLVMGetValueName(op1).getString();
        String op2Name = LLVMGetValueName(op2).getString();
        switch (LLVMGetInstructionOpcode(inst)) {
            case LLVMLoad:
                if (LLVMIsAConstantInt(op1) != null) {
                    vals.put(instName, new Value((int) LLVMConstIntGetZExtValue(op1)));
                } else if (vals.get(op1Name).isConst()) {
                    vals.put(instName, new Value(vals.get(op1Name).getConstant()));
                } else if (vals.get(op1Name).isNAC()) {
                    vals.put(instName, Value.NAC);
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            case LLVMAdd:
            case LLVMSub:
            case LLVMMul:
            case LLVMSDiv:
            case LLVMSRem:
            case LLVMXor:
                Value vx = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                Value vy = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op2Name);
                if (vx.isConst() && vy.isConst()) {
                    vals.put(instName, evaluateBinaryOp(inst, vx, vy));
                } else if (vx.isNAC() || vy.isNAC()) {
                    vals.put(instName, Value.NAC);
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            case LLVMStore:
                if (LLVMIsAConstantInt(op1) != null) {
                    vals.put(op2Name, new Value((int) LLVMConstIntGetZExtValue(op1)));
                } else if (vals.get(op1Name).isConst()) {
                    vals.put(op2Name, new Value(vals.get(op1Name).getConstant()));
                } else if (vals.get(op1Name).isNAC()) {
                    vals.put(op2Name, Value.NAC);
                } else {
                    vals.put(op2Name, Value.UNDEF);
                }
                break;
            case LLVMICmp:
                Value cmpX = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                Value cmpY = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op2Name);
                if (cmpX.isConst() && cmpY.isConst()) {
                    vals.put(instName, evaluateIcmp(inst, cmpX, cmpY));
                } else if (cmpX.isNAC() || cmpY.isNAC()) {
                    vals.put(instName, Value.NAC);
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            case LLVMZExt:
            case LLVMSExt:
                Value extVal = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                if (extVal.isConst()) {
                    vals.put(instName, new Value(extVal.getConstant()));
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            case LLVMAlloca:
            case LLVMRet:
            case LLVMBr:
                break;
            default:
                System.out.println("Unhandled instruction: " + LLVMGetValueName(inst).getString());
        }
        return vals;
    }

    private Value evaluateIcmp(LLVMValueRef inst, Value cmpX, Value cmpY) {
        int opcode = LLVMGetICmpPredicate(inst);
        switch (opcode) {
            case LLVMIntEQ:
                return new Value(cmpX.getConstant() == cmpY.getConstant() ? 1 : 0);
            case LLVMIntNE:
                return new Value(cmpX.getConstant() != cmpY.getConstant() ? 1 : 0);
            case LLVMIntSGT:
                return new Value(cmpX.getConstant() > cmpY.getConstant() ? 1 : 0);
            case LLVMIntSGE:
                return new Value(cmpX.getConstant() >= cmpY.getConstant() ? 1 : 0);
            case LLVMIntSLT:
                return new Value(cmpX.getConstant() < cmpY.getConstant() ? 1 : 0);
            case LLVMIntSLE:
                return new Value(cmpX.getConstant() <= cmpY.getConstant() ? 1 : 0);
            default:
                return Value.UNDEF;
        }
    }

    private Value evaluateBinaryOp(LLVMValueRef inst, Value vx, Value vy) {
        int opcode = LLVMGetInstructionOpcode(inst);
        switch (opcode) {
            case LLVMAdd:
                return new Value(vx.getConstant() + vy.getConstant());
            case LLVMSub:
                return new Value(vx.getConstant() - vy.getConstant());
            case LLVMMul:
                return new Value(vx.getConstant() * vy.getConstant());
            case LLVMSDiv:
                if (vy.getConstant() == 0) {
                    return Value.NAC;
                }
                return new Value(vx.getConstant() / vy.getConstant());
            case LLVMSRem:
                if (vy.getConstant() == 0) {
                    return Value.NAC;
                }
                return new Value(vx.getConstant() % vy.getConstant());
            case LLVMXor:
                return new Value(vx.getConstant() ^ vy.getConstant());
            default:
                return Value.UNDEF;
        }
    }

    private void buildCFG() {
        cfg = new HashMap<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    cfg.computeIfAbsent(bb, k -> new HashSet<>()).add(succ);
                }
            }
        }

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef prevInst = null;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                if (prevInst != null) {
                    addEdge(prevInst, inst);
                }
                prevInst = inst;

                if (LLVMGetNextInstruction(inst) == null) {
                    for (LLVMBasicBlockRef succ : cfg.getOrDefault(bb, Collections.emptySet())) {
                        LLVMValueRef firstSuccInst = LLVMGetFirstInstruction(succ);
                        if (firstSuccInst != null) {
                            addEdge(inst, firstSuccInst);
                        }
                    }
                }
            }
        }
    }

    private void addEdge(LLVMValueRef from, LLVMValueRef to) {
        successors.computeIfAbsent(from, k -> new HashSet<>()).add(to);
        predecessors.computeIfAbsent(to, k -> new HashSet<>()).add(from);
    }
}