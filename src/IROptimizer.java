import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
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
    Map<LLVMValueRef, Value> in = new HashMap<>();
    Map<LLVMValueRef, Value> out = new HashMap<>();
    private final List<LLVMValueRef> allInstructions = new ArrayList<>();

    public Module optimize(Module module) {
        for (LLVMValueRef func = LLVMGetFirstFunction(module.getRef()); func != null; func = LLVMGetNextFunction(func)) {
            constProp(func);
        }
        return module;
    }

    private void constProp(LLVMValueRef func) {
        buildCFG(func);

        Queue<LLVMValueRef> worklist = new LinkedList<>();
        for (LLVMValueRef inst : allInstructions) {
            in.put(inst, Value.getUNDEF());
            out.put(inst, Value.getUNDEF());
            worklist.add(inst);
        }

        while (!worklist.isEmpty()) {
            LLVMValueRef inst = worklist.poll();
            Value oldOut = out.get(inst);

            Value newIn = Value.getUNDEF();
            for (LLVMValueRef pred : predecessors.getOrDefault(inst, Collections.emptySet())) {
                newIn = meet(newIn, in.get(pred));
            }
            Value newOut = transfer(inst, newIn);

            if (!newOut.equals(oldOut)) {
                out.put(inst, newOut);
                in.put(inst, newIn);
                for (LLVMValueRef succ : successors.getOrDefault(inst, Collections.emptySet())) {
                    if (!worklist.contains(succ)) {
                        worklist.add(succ);
                    }
                }
            }
        }

        List<LLVMValueRef> toRemove = new ArrayList<>();
        for (LLVMValueRef inst : allInstructions) {
            int opcode = LLVMGetInstructionOpcode(inst);
            if (opcode == LLVMLoad || opcode == LLVMStore || opcode == LLVMAlloca || opcode == LLVMBr) {
                continue;
            }
            Value outVal = out.get(inst);
            if (outVal.isConst()) {
                System.out.println("Replacing " + LLVMGetValueName(inst) + " with constant " + outVal.getConstant());
                LLVMValueRef constInst = LLVMConstInt(LLVMTypeOf(inst), outVal.getConstant(), 0);
                LLVMReplaceAllUsesWith(inst, constInst);
                toRemove.add(inst);
            }
        }
        for (LLVMValueRef inst : toRemove) {
            LLVMInstructionEraseFromParent(inst);
        }
    }

    private Value meet(Value a, Value b) {
        if (a.equals(b)) {
            return a;
        }
        if (a.isUNDEF()) {
            return b;
        }
        if (b.isUNDEF()) {
            return a;
        }
        return Value.getNAC();
    }

    private Value transfer(LLVMValueRef inst, Value inVal) {
        Value val = inVal;
        switch (LLVMGetInstructionOpcode(inst)) {
            case LLVMLoad:
                if (LLVMIsAConstantInt(LLVMGetOperand(inst, 0)) != null) {
                    val = new Value((int) LLVMConstIntGetZExtValue(LLVMGetOperand(inst, 0)));
                }
            case LLVMAdd:
            case LLVMSub:
            case LLVMMul:
            case LLVMSDiv:
                return transferBinaryOp(inst, inVal);
            case LLVMAlloca:
                return Value.NAC;
            default:
                return inVal;
        }
    }

    private Value transferBinaryOp(LLVMValueRef inst, Value inVal) {
        LLVMValueRef lhs = LLVMGetOperand(inst, 0);
        LLVMValueRef rhs = LLVMGetOperand(inst, 1);
        Value lVal = getValue(lhs);
        Value rVal = getValue(rhs);

        if (lVal.isNAC() || rVal.isNAC()) return Value.NAC;
        if (!lVal.isConst() || !rVal.isConst()) return Value.UNDEF;

        long result = 0;
        switch (LLVMGetInstructionOpcode(inst)) {
            case LLVMAdd: result = lVal.getConstant() + rVal.getConstant(); break;
            case LLVMSub: result = lVal.getConstant() - rVal.getConstant(); break;
            case LLVMMul: result = (long) lVal.getConstant() * rVal.getConstant(); break;
            case LLVMSDiv:
                if (rVal.getConstant() == 0) return Value.NAC;
                result = lVal.getConstant() / rVal.getConstant();
                break;
        }
        return new Value((int) result);
    }

    private Value getValue(LLVMValueRef value) {
        if (LLVMIsAConstant(value) != null) {
            return new Value((int) LLVMConstIntGetZExtValue(value));
        }

        for (LLVMValueRef defInst : allInstructions) {
            if (defInst == value) {
                return out.get(defInst);
            }
        }
        return Value.NAC;
    }

    private void buildCFG(LLVMValueRef func) {
        Map<LLVMBasicBlockRef, Set<LLVMBasicBlockRef>> bbPreds = new HashMap<>();
        Map<LLVMBasicBlockRef, Set<LLVMBasicBlockRef>> bbSuccs = new HashMap<>();

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    bbSuccs.computeIfAbsent(bb, k -> new HashSet<>()).add(succ);
                    bbPreds.computeIfAbsent(succ, k -> new HashSet<>()).add(bb);
                }
            }
        }

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef prevInst = null;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                allInstructions.add(inst);
                if (prevInst != null) {
                    addEdge(prevInst, inst);
                }
                prevInst = inst;

                if (inst == LLVMGetBasicBlockTerminator(bb)) {
                    for (LLVMBasicBlockRef succ : bbSuccs.getOrDefault(bb, Collections.emptySet())) {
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
