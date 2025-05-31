import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.llvm4j.llvm4j.Module;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class IROptimizer {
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
            if (this == obj) return true;
            if (!(obj instanceof Value)) return false;
            Value other = (Value) obj;
            return this.constant == other.constant && this.isNAC() == other.isNAC() && this.isUNDEF() == other.isUNDEF();
        }
    }

    private final Map<LLVMValueRef, Set<LLVMValueRef>> predecessors = new HashMap<>();
    private final Map<LLVMValueRef, Set<LLVMValueRef>> successors = new HashMap<>();
    Map<LLVMValueRef, Map<LLVMValueRef, Value>> in = new HashMap<>();
    Map<LLVMValueRef, Map<LLVMValueRef, Value>> out = new HashMap<>();
    private final Set<LLVMValueRef> globalVars = new HashSet<>();
    private final Set<LLVMValueRef> allVars = new HashSet<>();
    private LLVMValueRef mainFunc;
    private Map<LLVMBasicBlockRef, Set<LLVMBasicBlockRef>> cfg = new HashMap<>();

    public Module optimize(Module module) {
        for (LLVMValueRef value = LLVMGetFirstGlobal(module.getRef()); value != null; value = LLVMGetNextGlobal(value)) {
            globalVars.add(value);
        }

        mainFunc = LLVMGetNamedFunction(module.getRef(), "main");
        buildCFG();
        handleGlobalVars();

        constProp();

        removeUnusedVars();

        removeDeadCode();
        return module;
    }

    private void removeDeadCode() {
        removeUnreachableBlocks();

        markUnreachableBlocks();

        //removeRedundantBranches();
    }

    private void markUnreachableBlocks() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                if (numSuccessors == 2 && LLVMIsAConstantInt(LLVMGetOperand(terminator, 0)) != null) {
                    int condValue = (int) LLVMConstIntGetZExtValue(LLVMGetOperand(terminator, 0));
                    LLVMBasicBlockRef trueBlock = LLVMGetSuccessor(terminator, 0);
                    LLVMBasicBlockRef falseBlock = LLVMGetSuccessor(terminator, 1);
                    LLVMBasicBlockRef target = (condValue != 0) ? trueBlock : falseBlock;
                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMPositionBuilderAtEnd(builder, bb);
                    LLVMValueRef branchInst = LLVMBuildBr(builder, target);
                    LLVMInsertIntoBuilder(builder, branchInst);
                    LLVMInstructionEraseFromParent(terminator);
                }
            }
            System.out.println("Basic Block: " + LLVMGetBasicBlockName(bb).getString());
            System.out.println("  Terminator: " + (LLVMGetBasicBlockTerminator(bb) != null ? LLVMGetValueName(LLVMGetBasicBlockTerminator(bb)).getString() : "None"));
        }
    }

    private void removeUnreachableBlocks() {
        Set<LLVMBasicBlockRef> reachableBlocks = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(LLVMGetEntryBasicBlock(mainFunc));
        reachableBlocks.add(LLVMGetEntryBasicBlock(mainFunc));

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef bb = queue.poll();
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
                if (terminator != null) {
                    int numSuccessors = LLVMGetNumSuccessors(terminator);
                    for (int i = 0; i < numSuccessors; i++) {
                        LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                        if (!reachableBlocks.contains(succ)) {
                            reachableBlocks.add(succ);
                            queue.add(succ);
                        }
                    }
                }
            }
        }

        List<LLVMBasicBlockRef> blocksToRemove = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            if (!reachableBlocks.contains(bb)) {
                blocksToRemove.add(bb);
            }
        }

        for (LLVMBasicBlockRef block : blocksToRemove) {
            LLVMRemoveBasicBlockFromParent(block);
        }
    }

    private void removeRedundantBranches() {
        List<LLVMBasicBlockRef> blocksToRemove = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                if (numSuccessors == 1) {
                    LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
                    List<LLVMValueRef> instructionsToMove = new ArrayList<>();
                    for (LLVMValueRef inst = LLVMGetFirstInstruction(target); inst != null; inst = LLVMGetNextInstruction(inst)) {
                            instructionsToMove.add(inst);
                    }
                    LLVMInstructionEraseFromParent(terminator);
                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMPositionBuilderAtEnd(builder, bb);
                    for (LLVMValueRef inst : instructionsToMove) {
                        LLVMInstructionRemoveFromParent(inst);
                        LLVMInsertIntoBuilder(builder, inst);
                    }
                    blocksToRemove.add(target);
                } else if (numSuccessors == 2 && LLVMIsAConstantInt(LLVMGetOperand(terminator, 0)) != null) {
                    int condValue = (int) LLVMConstIntGetZExtValue(LLVMGetOperand(terminator, 0));
                    LLVMBasicBlockRef trueBlock = LLVMGetSuccessor(terminator, 0);
                    LLVMBasicBlockRef falseBlock = LLVMGetSuccessor(terminator, 1);
                    LLVMBasicBlockRef target = (condValue != 0) ? trueBlock : falseBlock;

                    List<LLVMValueRef> instructionsToMove = new ArrayList<>();
                    for (LLVMValueRef inst = LLVMGetFirstInstruction(target); inst != null; inst = LLVMGetNextInstruction(inst)) {
                        instructionsToMove.add(inst);
                    }
                    LLVMInstructionEraseFromParent(terminator);
                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMPositionBuilderAtEnd(builder, bb);
                    for (LLVMValueRef inst : instructionsToMove) {
                        LLVMInstructionRemoveFromParent(inst);
                        LLVMInsertIntoBuilder(builder, inst);
                    }
                    blocksToRemove.add(falseBlock);
                    blocksToRemove.add(trueBlock);
                }
            }
        }

        for (LLVMBasicBlockRef block : blocksToRemove) {
            LLVMRemoveBasicBlockFromParent(block);
        }
    }

    private void collectAllVars() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int numOperands = LLVMGetNumOperands(inst);
                if (!LLVMGetValueName(inst).getString().isEmpty()) {
                    allVars.add(inst);
                }
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    if (LLVMIsAConstant(operand) == null) {
                        allVars.add(operand);
                    }
                }
            }
        }
    }

    private void removeUnusedVars() {
        collectAllVars();
        List<LLVMValueRef> toRemove = new ArrayList<>();

        for (LLVMValueRef var : allVars) {
            if (getVarUseCount(var) > 0) {
                continue;
            }
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    int opcode = LLVMGetInstructionOpcode(inst);
                    if (opcode == LLVMStore) {
                        LLVMValueRef operand = LLVMGetOperand(inst, 1);
                        if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(operand).getString())) {
                            toRemove.add(inst);
                        }
                    } else if (opcode == LLVMAlloca) {
                        if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                            toRemove.add(inst);
                        }
                    }
                }
            }
        }
        for (LLVMValueRef inst : toRemove) {
            LLVMInstructionEraseFromParent(inst);
        }
    }

    private void handleGlobalVars() {
        for (LLVMValueRef var : globalVars) {
            if (getVarDefCount(var) == 0) {
                LLVMValueRef constInst = LLVMConstInt(LLVMTypeOf(var), LLVMConstIntGetZExtValue(LLVMGetInitializer(var)), 0);
                LLVMReplaceAllUsesWith(var, constInst);
            }
        }
    }

    private void constProp() {
        Queue<LLVMValueRef> worklist = new LinkedList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int numOperands = LLVMGetNumOperands(inst);
                Map<LLVMValueRef, Value> inVals = new HashMap<>();
                Map<LLVMValueRef, Value> outVals = new HashMap<>();
                if (!LLVMGetValueName(inst).getString().isEmpty()) {
                    inVals.put(inst, Value.getUNDEF());
                    outVals.put(inst, Value.getUNDEF());
                }
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    inVals.put(operand, Value.getUNDEF());
                    outVals.put(operand, Value.getUNDEF());
                }
                in.put(inst, inVals);
                out.put(inst, outVals);
                worklist.add(inst);
            }
        }

        while (!worklist.isEmpty()) {
            LLVMValueRef inst = worklist.poll();
            Map<LLVMValueRef, Value> oldOut = out.get(inst);

            Map<LLVMValueRef, Value> newIn = new HashMap<>();
            if (predecessors.get(inst) == null) {
                newIn = in.get(inst);
            } else {
                for (LLVMValueRef pred : predecessors.getOrDefault(inst, Collections.emptySet())) {
                    if (newIn.isEmpty()) {
                        newIn.putAll(out.get(pred));
                    } else {
                        Map<LLVMValueRef, Value> predOut = out.get(pred);
                        for (LLVMValueRef var : predOut.keySet()) {
                            if (!newIn.containsKey(var)) {
                                newIn.put(var, Value.getUNDEF());
                            }
                            newIn.put(var, meet(newIn.get(var), predOut.get(var)));
                        }
                    }
                }
            }
            newIn.putIfAbsent(inst, Value.getUNDEF());
            Map<LLVMValueRef, Value> newOut = transfer(inst, newIn);

            out.put(inst, newOut);
            in.put(inst, newIn);

            if (newOut.get(inst).equals(oldOut.get(inst))) {
                for (LLVMValueRef succ : successors.getOrDefault(inst, Collections.emptySet())) {
                    if (!worklist.contains(succ)) {
                        worklist.add(succ);
                    }
                }
            }
        }

        List<LLVMValueRef> toRemove = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                if (opcode == LLVMStore || opcode == LLVMAlloca || opcode == LLVMBr) {
                    continue;
                }
                Value outVal = out.get(inst).get(inst);
                if (outVal.isConst()) {
                    LLVMValueRef constInst = LLVMConstInt(LLVMTypeOf(inst), outVal.getConstant(), 0);
                    LLVMReplaceAllUsesWith(inst, constInst);
                    toRemove.add(inst);
                }
            }
        }
        for (LLVMValueRef inst : toRemove) {
            LLVMInstructionEraseFromParent(inst);
        }
    }

    private Value meet(Value a, Value b) {
        if (a.equals(b)) return a;
        if (a.isUNDEF()) return b;
        if (b.isUNDEF()) return a;
        return Value.getNAC();
    }

    private Map<LLVMValueRef, Value> transfer(LLVMValueRef inst, Map<LLVMValueRef, Value> inVals) {
        Map<LLVMValueRef, Value> vals = new HashMap<>(inVals);
        LLVMValueRef op1 = LLVMGetOperand(inst, 0);
        LLVMValueRef op2 = LLVMGetOperand(inst, 1);
        switch (LLVMGetInstructionOpcode(inst)) {
            case LLVMLoad:
                LLVMValueRef operand = LLVMGetOperand(inst, 0);
                if (LLVMIsAConstantInt(operand) != null) {
                    vals.put(inst, new Value((int) LLVMConstIntGetZExtValue(operand)));
                } else if (vals.get(operand).isConst()) {
                    vals.put(inst, new Value(vals.get(operand).getConstant()));
                }
                break;
            case LLVMAdd:
            case LLVMSub:
            case LLVMMul:
            case LLVMSDiv:
            case LLVMSRem:
            case LLVMXor:
                Value vx = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1);
                Value vy = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op2);
                if (vx.isConst() && vy.isConst()) {
                    vals.put(inst, evaluateBinaryOp(inst, vx, vy));
                } else if (vx.isNAC() || vy.isNAC()) {
                    vals.put(inst, Value.NAC);
                } else {
                    vals.put(inst, Value.UNDEF);
                }
                break;
            case LLVMStore:
                if (LLVMIsAConstantInt(op1) != null) {
                    vals.put(op2, new Value((int) LLVMConstIntGetZExtValue(op1)));
                } else if (vals.get(op1).isConst()) {
                    vals.put(op2, new Value(vals.get(op1).getConstant()));
                }
                break;
            case LLVMICmp:
                Value cmpX = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1);
                Value cmpY = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op2);
                if (cmpX.isConst() && cmpY.isConst()) {
                    vals.put(inst, evaluateIcmp(inst, cmpX, cmpY));
                } else if (cmpX.isNAC() || cmpY.isNAC()) {
                    vals.put(inst, Value.NAC);
                } else {
                    vals.put(inst, Value.UNDEF);
                }
                break;
            case LLVMZExt:
            case LLVMSExt:
                Value extVal = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1);
                if (extVal.isConst()) {
                    vals.put(inst, new Value(extVal.getConstant()));
                } else {
                    vals.put(inst, Value.UNDEF);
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

    private int getVarDefCount(LLVMValueRef var) {
        int count = 0;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                    count++;
                }
            }
        }
        return count;
    }

    private int getVarUseCount(LLVMValueRef var) {
        int count = 0;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                if (opcode == LLVMStore || opcode == LLVMAlloca || opcode == LLVMBr) {
                    continue;
                }
                int numOperands = LLVMGetNumOperands(inst);
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(operand).getString())) {
                        count++;
                    }
                }
            }
        }
        return count;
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
