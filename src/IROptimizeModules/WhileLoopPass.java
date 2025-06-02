package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class WhileLoopPass {
    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef module;
    private boolean optimized = false;
    private boolean hasInfiniteLoops = false;

    private final Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = new HashMap<>();
    private final Set<LLVMBasicBlockRef> loopHeaders = new HashSet<>();
    private final Map<LLVMBasicBlockRef, Integer> loopTripCount = new HashMap<>();

    Map<String, ConstProp.Value> values = new HashMap<>();
    Map<LLVMValueRef, Set<LLVMValueRef>> successors = new HashMap<>();
    private final Set<LLVMValueRef> constGlobalVars = new HashSet<>();

    public boolean isOptimized() {
        return optimized;
    }

    public WhileLoopPass(LLVMModuleRef moduleRef) {
        this.module = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
        handleGlobalVars();
    }

    public void run() {
        initialize();
        buildCFG();
        getLoopHeaders();
        detectInfiniteLoops();
        if (hasInfiniteLoops) {
            return ;
        }
        getLoopTripCount();
        optimizeWhileLoop();
    }

    private void optimizeWhileLoop() {
        for (LLVMBasicBlockRef header : loopHeaders) {
            int tripCount = loopTripCount.getOrDefault(header, 0);
            if (tripCount == 1) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(header);
                LLVMSetOperand(terminator, 0, LLVMConstInt(LLVMInt32Type(), 0, 0));
            } else if (tripCount == 2) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(header);
                LLVMSetOperand(terminator, 0, LLVMConstInt(LLVMInt32Type(), 1, 0));
                LLVMBasicBlockRef whileBody = LLVMGetSuccessor(terminator, 0);
                LLVMBasicBlockRef whileExit = LLVMGetSuccessor(terminator, 1);
                LLVMSetSuccessor(LLVMGetBasicBlockTerminator(whileBody), 0, whileExit);
            }
        }
    }

    private void getLoopTripCount() {
        loopTripCount.clear();
        Queue<LLVMValueRef> worklist = new LinkedList<>();

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                String instName = LLVMGetValueName(inst).getString();

                if (!instName.isEmpty()) {
                    values.put(instName, ConstProp.Value.getUNDEF());
                }

                int numOperands = LLVMGetNumOperands(inst);
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    String operandName = LLVMGetValueName(operand).getString();
                    if (!operandName.isEmpty() && LLVMIsABasicBlock(operand) == null) {
                        values.putIfAbsent(operandName, ConstProp.Value.getUNDEF());
                    }
                }

                for (LLVMValueRef value = LLVMGetFirstGlobal(module); value != null; value = LLVMGetNextGlobal(value)) {
                    String globalName = LLVMGetValueName(value).getString();
                    if (!constGlobalVars.contains(value) && !globalName.isEmpty()) {
                        values.putIfAbsent(globalName, ConstProp.Value.getUNDEF());
                    } else if (constGlobalVars.contains(value)) {
                        long val = LLVMConstIntGetZExtValue(LLVMGetInitializer(value));
                        values.putIfAbsent(globalName, new ConstProp.Value((int) val));
                    }
                }
            }
        }

        worklist.add(LLVMGetFirstInstruction(LLVMGetEntryBasicBlock(mainFunc)));
        while (!worklist.isEmpty()) {
            LLVMValueRef inst = worklist.poll();
            for (LLVMBasicBlockRef bb : loopHeaders) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
                if (inst.equals(terminator)) {
                    if (!loopTripCount.containsKey(bb)) {
                        loopTripCount.put(bb, 0);
                    }
                    loopTripCount.put(bb, loopTripCount.get(bb) + 1);
                }
            }
            values = transfer(inst, values);
            Set<LLVMValueRef> succs = successors.getOrDefault(inst, Collections.emptySet());
            if (succs.size() == 1) {
                worklist.add(succs.iterator().next());
            } else if (succs.size() == 2) {
                LLVMValueRef cond = LLVMGetOperand(inst, 0);
                String condName = LLVMGetValueName(cond).getString();
                int condValue = values.get(condName).getConstant();
                LLVMBasicBlockRef target = (condValue != 0) ?
                        LLVMGetSuccessor(inst, 0) :
                        LLVMGetSuccessor(inst, 1);
                if (target != null && !loopHeaders.contains(target)) {
                    worklist.add(LLVMGetFirstInstruction(target));
                }
            }
        }
    }

    private void initialize() {
        optimized = false;
    }

    private void getLoopHeaders() {
        loopHeaders.clear();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        Set<LLVMBasicBlockRef> visited = new HashSet<>();
        queue.add(LLVMGetEntryBasicBlock(mainFunc));

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef current = queue.poll();
            visited.add(current);

            List<LLVMBasicBlockRef> successors = cfg.get(current);
            if (successors != null) {
                for (LLVMBasicBlockRef succ : successors) {
                    if (visited.contains(succ)) {
                        if (succ == current) {
                            continue;
                        }
                        loopHeaders.add(succ);
                    } else {
                        queue.add(succ);
                    }
                }
            }
        }
    }

    private void buildCFG() {
        cfg.clear();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            List<LLVMBasicBlockRef> successors = new ArrayList<>();
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    successors.add(succ);
                }
            }
            cfg.put(bb, successors);
        }

        successors.clear();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef prevInst = null;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                if (prevInst != null) {
                    successors.computeIfAbsent(prevInst, k -> new HashSet<>()).add(inst);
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
                        successors.computeIfAbsent(terminator, k -> new HashSet<>()).add(firstSuccInst);
                    }
                }
            }
        }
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

    private Map<String, ConstProp.Value> transfer(LLVMValueRef inst, Map<String, ConstProp.Value> inVals) {
        Map<String, ConstProp.Value> vals = new HashMap<>(inVals);
        LLVMValueRef op1 = LLVMGetOperand(inst, 0);
        LLVMValueRef op2 = LLVMGetOperand(inst, 1);
        String instName = LLVMGetValueName(inst).getString();
        String op1Name = LLVMGetValueName(op1).getString();
        String op2Name = LLVMGetValueName(op2).getString();
        switch (LLVMGetInstructionOpcode(inst)) {
            case LLVMLoad:
                if (LLVMIsAConstantInt(op1) != null) {
                    vals.put(instName, new ConstProp.Value((int) LLVMConstIntGetZExtValue(op1)));
                } else if (vals.get(op1Name).isConst()) {
                    vals.put(instName, new ConstProp.Value(vals.get(op1Name).getConstant()));
                } else if (vals.get(op1Name).isNAC()) {
                    vals.put(instName, ConstProp.Value.NAC);
                } else {
                    vals.put(instName, ConstProp.Value.UNDEF);
                }
                break;
            case LLVMAdd:
            case LLVMSub:
            case LLVMMul:
            case LLVMSDiv:
            case LLVMSRem:
            case LLVMXor:
                ConstProp.Value vx = LLVMIsAConstant(op1) != null ? new ConstProp.Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                ConstProp.Value vy = LLVMIsAConstant(op2) != null ? new ConstProp.Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op2Name);
                if (vx.isConst() && vy.isConst()) {
                    vals.put(instName, evaluateBinaryOp(inst, vx, vy));
                } else if (vx.isNAC() || vy.isNAC()) {
                    vals.put(instName, ConstProp.Value.NAC);
                } else {
                    vals.put(instName, ConstProp.Value.UNDEF);
                }
                break;
            case LLVMStore:
                if (LLVMIsAConstantInt(op1) != null) {
                    vals.put(op2Name, new ConstProp.Value((int) LLVMConstIntGetZExtValue(op1)));
                } else if (vals.get(op1Name).isConst()) {
                    vals.put(op2Name, new ConstProp.Value(vals.get(op1Name).getConstant()));
                } else if (vals.get(op1Name).isNAC()) {
                    vals.put(op2Name, ConstProp.Value.NAC);
                } else {
                    vals.put(op2Name, ConstProp.Value.UNDEF);
                }
                break;
            case LLVMICmp:
                ConstProp.Value cmpX = LLVMIsAConstant(op1) != null ? new ConstProp.Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                ConstProp.Value cmpY = LLVMIsAConstant(op2) != null ? new ConstProp.Value((int) LLVMConstIntGetZExtValue(op2)) : vals.get(op2Name);
                if (cmpX.isConst() && cmpY.isConst()) {
                    vals.put(instName, evaluateIcmp(inst, cmpX, cmpY));
                } else if (cmpX.isNAC() || cmpY.isNAC()) {
                    vals.put(instName, ConstProp.Value.NAC);
                } else {
                    vals.put(instName, ConstProp.Value.UNDEF);
                }
                break;
            case LLVMZExt:
            case LLVMSExt:
                ConstProp.Value extVal = LLVMIsAConstant(op1) != null ? new ConstProp.Value((int) LLVMConstIntGetZExtValue(op1)) : vals.get(op1Name);
                if (extVal.isConst()) {
                    vals.put(instName, new ConstProp.Value(extVal.getConstant()));
                } else {
                    vals.put(instName, ConstProp.Value.UNDEF);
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

    private ConstProp.Value evaluateIcmp(LLVMValueRef inst, ConstProp.Value cmpX, ConstProp.Value cmpY) {
        int opcode = LLVMGetICmpPredicate(inst);
        switch (opcode) {
            case LLVMIntEQ:
                return new ConstProp.Value(cmpX.getConstant() == cmpY.getConstant() ? 1 : 0);
            case LLVMIntNE:
                return new ConstProp.Value(cmpX.getConstant() != cmpY.getConstant() ? 1 : 0);
            case LLVMIntSGT:
                return new ConstProp.Value(cmpX.getConstant() > cmpY.getConstant() ? 1 : 0);
            case LLVMIntSGE:
                return new ConstProp.Value(cmpX.getConstant() >= cmpY.getConstant() ? 1 : 0);
            case LLVMIntSLT:
                return new ConstProp.Value(cmpX.getConstant() < cmpY.getConstant() ? 1 : 0);
            case LLVMIntSLE:
                return new ConstProp.Value(cmpX.getConstant() <= cmpY.getConstant() ? 1 : 0);
            default:
                return ConstProp.Value.UNDEF;
        }
    }

    private ConstProp.Value evaluateBinaryOp(LLVMValueRef inst, ConstProp.Value vx, ConstProp.Value vy) {
        int opcode = LLVMGetInstructionOpcode(inst);
        switch (opcode) {
            case LLVMAdd:
                return new ConstProp.Value(vx.getConstant() + vy.getConstant());
            case LLVMSub:
                return new ConstProp.Value(vx.getConstant() - vy.getConstant());
            case LLVMMul:
                return new ConstProp.Value(vx.getConstant() * vy.getConstant());
            case LLVMSDiv:
                if (vy.getConstant() == 0) return ConstProp.Value.NAC;
                return new ConstProp.Value(vx.getConstant() / vy.getConstant());
            case LLVMSRem:
                if (vy.getConstant() == 0) return ConstProp.Value.NAC;
                return new ConstProp.Value(vx.getConstant() % vy.getConstant());
            case LLVMXor:
                return new ConstProp.Value(vx.getConstant() ^ vy.getConstant());
            default:
                return ConstProp.Value.UNDEF;
        }
    }

    private void detectInfiniteLoops() {
        for (LLVMBasicBlockRef header : loopHeaders) {
            Set<LLVMBasicBlockRef> loopBody = new HashSet<>();
            Queue<LLVMBasicBlockRef> queue = new LinkedList<>();

            for (LLVMBasicBlockRef bb : cfg.keySet()) {
                if (cfg.get(bb).contains(header)) {
                    loopBody.add(bb);
                    queue.add(bb);
                }
            }
            loopBody.add(header);

            while (!queue.isEmpty()) {
                LLVMBasicBlockRef node = queue.poll();
                for (LLVMBasicBlockRef bb : cfg.keySet()) {
                    if (cfg.get(bb).contains(node) && !loopBody.contains(bb)) {
                        loopBody.add(bb);
                        queue.add(bb);
                    }
                }
            }

            LLVMValueRef brInst = LLVMGetBasicBlockTerminator(header);
            if (LLVMGetNumOperands(brInst) == 3) {
                LLVMValueRef cond = LLVMGetOperand(brInst, 0);
                if (LLVMGetInstructionOpcode(cond) == LLVMICmp) {
                    int pred = LLVMGetICmpPredicate(cond);
                    if (pred == LLVMIntSLT || pred == LLVMIntSLE) {
                        LLVMValueRef var = LLVMGetOperand(cond, 0);
                        boolean decOp = false;
                        for (LLVMBasicBlockRef node : loopBody) {
                            for (LLVMValueRef inst = LLVMGetFirstInstruction(node); inst != null; inst = LLVMGetNextInstruction(inst)) {
                                if (LLVMGetInstructionOpcode(inst) == LLVMSub
                                        && LLVMGetOperand(inst, 0).equals(var)
                                        && LLVMIsAConstantInt(LLVMGetOperand(inst, 1)) != null) {
                                    decOp = true;
                                    break;
                                }
                            }
                            if (decOp) break;
                        }
                        if (decOp) {
                            hasInfiniteLoops = true;
                            continue;
                        }
                    }
                }
            }

            boolean hasExit = false;
            for (LLVMBasicBlockRef node : loopBody) {
                List<LLVMBasicBlockRef> succs = cfg.get(node);
                if (succs != null) {
                    for (LLVMBasicBlockRef succ : succs) {
                        if (!loopBody.contains(succ)) {
                            hasExit = true;
                            break;
                        }
                    }
                }
                if (hasExit) break;
            }
            if (!hasExit) {
                hasInfiniteLoops = true;
            }
        }
    }
}
