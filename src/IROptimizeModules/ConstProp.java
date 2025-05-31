package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class ConstProp {
    private final LLVMValueRef mainFunc;
    Map<LLVMValueRef, Map<String, Value>> in = new HashMap<>();
    Map<LLVMValueRef, Map<String, Value>> out = new HashMap<>();
    Map<LLVMValueRef, Set<LLVMValueRef>> predecessors = new HashMap<>();
    Map<LLVMValueRef, Set<LLVMValueRef>> successors = new HashMap<>();
    private boolean optimized = false;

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
        constProp();
    }

    private void initialize() {
        optimized = false;
        in.clear();
        out.clear();
        predecessors.clear();
        successors.clear();
    }

    private void constProp() {
        buildCFG();
        Queue<LLVMValueRef> worklist = new LinkedList<>();

        // 初始化所有指令
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                Map<String, Value> inVals = new HashMap<>();
                Map<String, Value> outVals = new HashMap<>();
                String instName = LLVMGetValueName(inst).getString();

                if (!instName.isEmpty()) {
                    inVals.put(instName, Value.getUNDEF());
                    outVals.put(instName, Value.getUNDEF());
                }

                int numOperands = LLVMGetNumOperands(inst);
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
                if ((oldValue.isUNDEF() && newValue.isUNDEF()) ||
                        (oldValue.isNAC() && newValue.isNAC())) {
                    continue;
                }
                if (!newValue.equals(oldValue)) {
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
        //removeDeadLoops(); // 直接删除无效循环
    }

    // 新增：直接删除无效的while循环
    private void removeDeadLoops() {
        List<LLVMBasicBlockRef> blocksToDelete = new ArrayList<>();

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;

            // 检查是否是条件分支（while循环的条件块）
            if (LLVMGetInstructionOpcode(terminator) == LLVMBr &&
                    LLVMGetNumOperands(terminator) == 3) {

                LLVMValueRef cond = LLVMGetOperand(terminator, 0);
                boolean isFalse = false;

                // 情况1：条件本身是常量0
                if (LLVMIsAConstantInt(cond) != null) {
                    long condValue = LLVMConstIntGetZExtValue(cond);
                    if (condValue == 0) {
                        isFalse = true;
                    }
                }
                // 情况2：条件变量被传播为常量0
                else {
                    String condName = LLVMGetValueName(cond).getString();
                    if (condName != null && !condName.isEmpty()) {
                        for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                            if (in.get(inst) != null && in.get(inst).containsKey(condName)) {
                                Value val = in.get(inst).get(condName);
                                if (val.isConst() && val.getConstant() == 0) {
                                    isFalse = true;
                                    break;
                                }
                            }
                        }
                    }
                }

                if (isFalse) {
                    // 找到循环体的第一个块
                    LLVMBasicBlockRef bodyBlock = LLVMGetSuccessor(terminator, 1);

                    // 找到循环退出块
                    LLVMBasicBlockRef exitBlock = LLVMGetSuccessor(terminator, 2);

                    // 修改前导块直接跳转到退出块
                    LLVMBasicBlockRef prevBlock = getPreviousBlock(bb);
                    if (prevBlock != null) {
                        LLVMValueRef prevTerm = LLVMGetBasicBlockTerminator(prevBlock);
                        if (prevTerm != null) {
                            // 替换分支目标为退出块
                            for (int i = 0; i < LLVMGetNumSuccessors(prevTerm); i++) {
                                if (LLVMGetSuccessor(prevTerm, i) == bb) {
                                    LLVMSetSuccessor(prevTerm, i, exitBlock);
                                }
                            }
                        }
                    }

                    // 标记循环体块和条件块为待删除
                    blocksToDelete.add(bb);
                    if (bodyBlock != null) {
                        blocksToDelete.add(bodyBlock);
                    }
                }
            }
        }

        // 删除标记的块
        for (LLVMBasicBlockRef bb : blocksToDelete) {
            optimized = true;
            deleteBasicBlock(bb);
        }
    }

    // 新增：获取前一个基本块
    private LLVMBasicBlockRef getPreviousBlock(LLVMBasicBlockRef bb) {
        LLVMBasicBlockRef prev = null;
        for (LLVMBasicBlockRef current = LLVMGetFirstBasicBlock(mainFunc); current != null; current = LLVMGetNextBasicBlock(current)) {
            if (current == bb) {
                return prev;
            }
            prev = current;
        }
        return null;
    }

    // 新增：安全删除基本块
    private void deleteBasicBlock(LLVMBasicBlockRef bb) {
        // 首先删除块内所有指令
        LLVMValueRef inst = LLVMGetFirstInstruction(bb);
        while (inst != null) {
            LLVMValueRef next = LLVMGetNextInstruction(inst);
            LLVMInstructionEraseFromParent(inst);
            inst = next;
        }

        // 然后删除基本块本身
        LLVMDeleteBasicBlock(bb);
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

                if (outVal != null && outVal.isConst()) {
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
        int opcode = LLVMGetInstructionOpcode(inst);

        switch (opcode) {
            case LLVMLoad: {
                LLVMValueRef op1 = LLVMGetOperand(inst, 0);
                String instName = LLVMGetValueName(inst).getString();
                String op1Name = LLVMGetValueName(op1).getString();

                if (LLVMIsAConstantInt(op1) != null) {
                    vals.put(instName, new Value((int) LLVMConstIntGetZExtValue(op1)));
                } else if (inVals.containsKey(op1Name) && inVals.get(op1Name).isConst()) {
                    vals.put(instName, new Value(inVals.get(op1Name).getConstant()));
                } else if (inVals.containsKey(op1Name) && inVals.get(op1Name).isNAC()) {
                    vals.put(instName, Value.NAC);
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            }
            case LLVMAdd:
            case LLVMSub:
            case LLVMMul:
            case LLVMSDiv:
            case LLVMSRem:
            case LLVMXor: {
                LLVMValueRef op1 = LLVMGetOperand(inst, 0);
                LLVMValueRef op2 = LLVMGetOperand(inst, 1);
                String instName = LLVMGetValueName(inst).getString();
                String op1Name = LLVMGetValueName(op1).getString();
                String op2Name = LLVMGetValueName(op2).getString();

                Value vx = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) :
                        (inVals.containsKey(op1Name) ? inVals.get(op1Name) : Value.UNDEF);
                Value vy = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) :
                        (inVals.containsKey(op2Name) ? inVals.get(op2Name) : Value.UNDEF);

                if (vx.isConst() && vy.isConst()) {
                    vals.put(instName, evaluateBinaryOp(inst, vx, vy));
                } else if (vx.isNAC() || vy.isNAC()) {
                    vals.put(instName, Value.NAC);
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            }
            case LLVMStore: {
                LLVMValueRef op1 = LLVMGetOperand(inst, 0);
                LLVMValueRef op2 = LLVMGetOperand(inst, 1);
                String op1Name = LLVMGetValueName(op1).getString();
                String op2Name = LLVMGetValueName(op2).getString();

                if (LLVMIsAConstantInt(op1) != null) {
                    vals.put(op2Name, new Value((int) LLVMConstIntGetZExtValue(op1)));
                } else if (inVals.containsKey(op1Name) && inVals.get(op1Name).isConst()) {
                    vals.put(op2Name, new Value(inVals.get(op1Name).getConstant()));
                } else if (inVals.containsKey(op1Name) && inVals.get(op1Name).isNAC()) {
                    vals.put(op2Name, Value.NAC);
                } else {
                    vals.put(op2Name, Value.UNDEF);
                }
                break;
            }
            case LLVMICmp: {
                LLVMValueRef op1 = LLVMGetOperand(inst, 0);
                LLVMValueRef op2 = LLVMGetOperand(inst, 1);
                String instName = LLVMGetValueName(inst).getString();
                String op1Name = LLVMGetValueName(op1).getString();
                String op2Name = LLVMGetValueName(op2).getString();

                Value cmpX = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) :
                        (inVals.containsKey(op1Name) ? inVals.get(op1Name) : Value.UNDEF);
                Value cmpY = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) :
                        (inVals.containsKey(op2Name) ? inVals.get(op2Name) : Value.UNDEF);

                if (cmpX.isConst() && cmpY.isConst()) {
                    vals.put(instName, evaluateIcmp(inst, cmpX, cmpY));
                } else if (cmpX.isNAC() || cmpY.isNAC()) {
                    vals.put(instName, Value.NAC);
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            }
            case LLVMZExt:
            case LLVMSExt: {
                LLVMValueRef op1 = LLVMGetOperand(inst, 0);
                String instName = LLVMGetValueName(inst).getString();
                String op1Name = LLVMGetValueName(op1).getString();

                Value extVal = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) :
                        (inVals.containsKey(op1Name) ? inVals.get(op1Name) : Value.UNDEF);

                if (extVal.isConst()) {
                    vals.put(instName, new Value(extVal.getConstant()));
                } else {
                    vals.put(instName, Value.UNDEF);
                }
                break;
            }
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
                if (vy.getConstant() == 0) return Value.NAC;
                return new Value(vx.getConstant() / vy.getConstant());
            case LLVMSRem:
                if (vy.getConstant() == 0) return Value.NAC;
                return new Value(vx.getConstant() % vy.getConstant());
            case LLVMXor:
                return new Value(vx.getConstant() ^ vy.getConstant());
            default:
                return Value.UNDEF;
        }
    }

    private void buildCFG() {
        predecessors.clear();
        successors.clear();

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef prevInst = null;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                if (prevInst != null) {
                    addEdge(prevInst, inst);
                }
                prevInst = inst;
            }

            // 处理基本块之间的边
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succBB = LLVMGetSuccessor(terminator, i);
                    LLVMValueRef firstSuccInst = LLVMGetFirstInstruction(succBB);
                    if (firstSuccInst != null) {
                        addEdge(terminator, firstSuccInst);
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