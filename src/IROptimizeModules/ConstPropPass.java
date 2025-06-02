package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class ConstPropPass {
    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef module;
    Map<LLVMValueRef, Map<String, Value>> in = new HashMap<>();
    Map<LLVMValueRef, Map<String, Value>> out = new HashMap<>();
    Map<LLVMValueRef, Set<LLVMValueRef>> predecessors = new HashMap<>();
    Map<LLVMValueRef, Set<LLVMValueRef>> successors = new HashMap<>();
    private final Set<LLVMValueRef> constGlobalVars = new HashSet<>();
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public ConstPropPass(LLVMModuleRef moduleRef) {
        this.module = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
        handleGlobalVars();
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
            this.constant = -1;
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
        Queue<LLVMValueRef> worklist = new LinkedList<>();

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

                for (LLVMValueRef value = LLVMGetFirstGlobal(module); value != null; value = LLVMGetNextGlobal(value)) {
                    String globalName = LLVMGetValueName(value).getString();
                    int initVal = (int) LLVMConstIntGetZExtValue(LLVMGetInitializer(value));
                    inVals.put(globalName, new Value(initVal));
                    outVals.put(globalName, new Value(initVal));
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
    }

    private void replaceConstants() {
        List<LLVMValueRef> toRemove = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                if (opcode == LLVMStore || opcode == LLVMAlloca || opcode == LLVMBr || opcode == LLVMRet) {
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
            LLVMInstructionRemoveFromParent(inst);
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
                } else if (LLVMIsAGlobalVariable(op1) != null && constGlobalVars.contains(op1)) {
                    vals.put(instName, new Value((int) LLVMConstIntGetZExtValue(LLVMGetInitializer(op1))));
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
                Value vx, vy;
                if (LLVMIsAGlobalVariable(op1) != null && constGlobalVars.contains(op1)) {
                    vx = new Value((int) LLVMConstIntGetZExtValue(LLVMGetInitializer(op1)));
                } else {
                    vx = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                }
                if (LLVMIsAGlobalVariable(op2) != null && constGlobalVars.contains(op2)) {
                    vy = new Value((int) LLVMConstIntGetZExtValue(LLVMGetInitializer(op2)));
                } else {
                    vy = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op2Name);
                }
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
                }  else if (LLVMIsAGlobalVariable(op1) != null && constGlobalVars.contains(op1)) {
                    vals.put(op2Name, new Value((int) LLVMConstIntGetZExtValue(LLVMGetInitializer(op1))));
                } else if (vals.get(op1Name).isConst()) {
                    vals.put(op2Name, new Value(vals.get(op1Name).getConstant()));
                } else if (vals.get(op1Name).isNAC()) {
                    vals.put(op2Name, Value.NAC);
                } else {
                    vals.put(op2Name, Value.UNDEF);
                }
                break;
            case LLVMICmp:
                Value cmpX, cmpY;
                if (LLVMIsAGlobalVariable(op1) != null && constGlobalVars.contains(op1)) {
                    cmpX = new Value((int) LLVMConstIntGetZExtValue(LLVMGetInitializer(op1)));
                } else {
                    cmpX = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                }
                if (LLVMIsAGlobalVariable(op2) != null && constGlobalVars.contains(op2)) {
                    cmpY = new Value((int) LLVMConstIntGetZExtValue(LLVMGetInitializer(op2)));
                } else {
                    cmpY = LLVMIsAConstant(op2) != null ? new Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op1Name);
                }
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
                Value extVal;
                if (LLVMIsAGlobalVariable(op1) != null && constGlobalVars.contains(op1)) {
                    extVal =  new Value((int) LLVMConstIntGetZExtValue(LLVMGetInitializer(op1)));
                } else {
                    extVal = LLVMIsAConstant(op1) != null ? new Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                }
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

    private void handleGlobalVars() {
        for (LLVMValueRef var = LLVMGetFirstGlobal(module); var!= null; var= LLVMGetNextGlobal(var)) {
            int count = 0;
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                        count++;
                    } else if (LLVMGetInstructionOpcode(inst) == LLVMStore &&
                            LLVMGetValueName(var).getString().equals(LLVMGetValueName(LLVMGetOperand(inst, 1)).getString())) {
                        count++;
                    }
                }
            }
            if (count == 0) {
                constGlobalVars.add(var);
            }
        }
    }
}

