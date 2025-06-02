package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.global.LLVM;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class WhileLoopPass {
    private static class LoopInfo {
        LLVMBasicBlockRef header;
        Set<LLVMBasicBlockRef> body = new HashSet<>();
        Map<LLVMValueRef, Integer> inductionVars = new HashMap<>();
        int startValue = 0;
        int step = 1;
        int endValue = 0;
        boolean increasing = true;
        boolean isInfinite = false;
        int tripCount = -1;
    }

    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef module;
    private final LLVMBuilderRef builder;
    private boolean optimized = false;

    private final Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = new HashMap<>();
    private final Map<LLVMBasicBlockRef, LoopInfo> loopInfoMap = new HashMap<>();
    private final Set<LLVMBasicBlockRef> loopHeaders = new HashSet<>();

    private final Map<String, Integer> constValues = new HashMap<>();

    private final Set<LLVMBasicBlockRef> blocksToRemove = new HashSet<>();

    public boolean isOptimized() {
        return optimized;
    }

    public WhileLoopPass(LLVMModuleRef moduleRef) {
        this.module = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
        this.builder = LLVMCreateBuilder();
        collectConstants();
    }

    public void run() {
        buildCFG();
        findNaturalLoops();
        analyzeLoops();
        optimizeLoops();
        removeMarkedBlocks();
        for (LLVMBasicBlockRef bb : loopHeaders) {
            System.out.println("Loop Header: " + LLVMGetBasicBlockName(bb).getString());
            LoopInfo loopInfo = loopInfoMap.get(bb);
            System.out.println("  Body: " + loopInfo.body.size() + " blocks");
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
    }

    private void findNaturalLoops() {
        loopInfoMap.clear();
        loopHeaders.clear();
        Map<LLVMBasicBlockRef, Integer> depthMap = new HashMap<>();
        Map<LLVMBasicBlockRef, LLVMBasicBlockRef> parentMap = new HashMap<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();

        LLVMBasicBlockRef entryBlock = LLVMGetEntryBasicBlock(mainFunc);
        queue.add(entryBlock);
        depthMap.put(entryBlock, 0);
        parentMap.put(entryBlock, null);

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef current = queue.poll();
            int currentDepth = depthMap.get(current);

            for (LLVMBasicBlockRef succ : cfg.getOrDefault(current, Collections.emptyList())) {
                if (!depthMap.containsKey(succ)) {
                    depthMap.put(succ, currentDepth + 1);
                    parentMap.put(succ, current);
                    queue.add(succ);
                } else {
                    int succDepth = depthMap.get(succ);
                    if (succDepth < currentDepth) {
                        LoopInfo loopInfo = new LoopInfo();
                        loopInfo.header = succ;
                        loopInfo.body.add(current);
                        loopInfoMap.put(succ, loopInfo);
                        loopHeaders.add(succ);
                    }
                }
            }
        }

        for (LLVMBasicBlockRef header : loopHeaders) {
            LoopInfo loopInfo = loopInfoMap.get(header);
            traverseLoopBody(header, loopInfo.body, new HashSet<>(loopInfo.body));
        }
    }

    private void traverseLoopBody(LLVMBasicBlockRef currentBlock,
                                  Set<LLVMBasicBlockRef> loopBody,
                                  Set<LLVMBasicBlockRef> visited) {
        for (LLVMBasicBlockRef predecessor : findPredecessors(currentBlock)) {
            if (!loopBody.contains(predecessor) && visited.add(predecessor)) {
                loopBody.add(predecessor);
                traverseLoopBody(predecessor, loopBody, visited);
            }
        }
    }

    private List<LLVMBasicBlockRef> findPredecessors(LLVMBasicBlockRef block) {
        List<LLVMBasicBlockRef> predecessors = new ArrayList<>();
        for (Map.Entry<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> entry : cfg.entrySet()) {
            if (entry.getValue().contains(block)) {
                predecessors.add(entry.getKey());
            }
        }
        return predecessors;
    }

    private void analyzeLoops() {
        for (LLVMBasicBlockRef header : loopHeaders) {
            LoopInfo loopInfo = loopInfoMap.get(header);
            analyzeLoopControl(loopInfo);
            analyzeInductionVars(loopInfo);
            calculateTripCount(loopInfo);
        }
    }

    private void analyzeLoopControl(LoopInfo loopInfo) {
        LLVMBasicBlockRef header = loopInfo.header;
        LLVMValueRef terminator = LLVMGetBasicBlockTerminator(header);

        if (LLVMIsABranchInst(terminator) == null || LLVMIsConditional(terminator) == 0) {
            loopInfo.isInfinite = true;
            return;
        }

        LLVMValueRef condition = LLVMGetOperand(terminator, 0);
        int opcode = LLVMGetInstructionOpcode(condition);

        if (opcode != LLVMICmp) {
            System.out.println("Unsupported loop condition: " + LLVMGetValueName(condition).getString());
            loopInfo.isInfinite = true;
            return;
        }

        int cmpType = LLVMGetICmpPredicate(condition);
        LLVMValueRef lhs = LLVMGetOperand(condition, 0);
        LLVMValueRef rhs = LLVMGetOperand(condition, 1);

        Integer inductionVar = findInductionVar(lhs, rhs, loopInfo);

        if (inductionVar != null) {
            loopInfo.increasing = (cmpType == LLVMIntSLT || cmpType == LLVMIntSLE);
            loopInfo.endValue = getConstantValue(rhs);
        } else {
            loopInfo.isInfinite = true;
        }
    }

    private Integer findInductionVar(LLVMValueRef lhs, LLVMValueRef rhs, LoopInfo loopInfo) {
        String lhsName = LLVMGetValueName(lhs).getString();
        String rhsName = LLVMGetValueName(rhs).getString();

        if (lhsName != null && loopInfo.inductionVars.containsKey(lhs)) {
            return loopInfo.inductionVars.get(lhs);
        }

        if (rhsName != null && loopInfo.inductionVars.containsKey(rhs)) {
            return loopInfo.inductionVars.get(rhs);
        }

        if (lhsName != null && constValues.containsKey(lhsName)) {
            return constValues.get(lhsName);
        }

        if (rhsName != null && constValues.containsKey(rhsName)) {
            return constValues.get(rhsName);
        }

        return null;
    }

    private void analyzeInductionVars(LoopInfo loopInfo) {
        for (LLVMBasicBlockRef bb : loopInfo.body) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb);
                 inst != null;
                 inst = LLVMGetNextInstruction(inst)) {

                int opcode = LLVMGetInstructionOpcode(inst);
                if (LLVMIsABinaryOperator(inst) != null) {
                    String varName = LLVMGetValueName(inst).getString();
                    if (varName != null) {
                        for (int i = 0; i < LLVMGetNumOperands(inst); i++) {
                            LLVMValueRef operand = LLVMGetOperand(inst, i);
                            String operandName = LLVMGetValueName(operand).getString();

                            if (operandName != null && loopInfo.inductionVars.containsKey(operand)) {
                                int step = analyzeStep(inst);
                                loopInfo.step = step;
                                loopInfo.inductionVars.put(inst,
                                        loopInfo.inductionVars.get(operand) + step);
                            }
                        }
                    }
                }
            }
        }
    }


    private int analyzeStep(LLVMValueRef inst) {
        int opcode = LLVMGetInstructionOpcode(inst);
        if (opcode == LLVMAdd) {
            LLVMValueRef operand = LLVMGetOperand(inst, 1);
            return getConstantValue(operand);
        } else if (opcode == LLVMSub) {
            LLVMValueRef operand = LLVMGetOperand(inst, 1);
            return -getConstantValue(operand);
        }
        return 0;
    }

    private void calculateTripCount(LoopInfo loopInfo) {
        if (loopInfo.isInfinite || loopInfo.step == 0) {
            loopInfo.tripCount = -1; // 未知
            return;
        }

        int start = loopInfo.startValue;
        int end = loopInfo.endValue;
        int step = loopInfo.step;
        boolean increasing = loopInfo.increasing;

        if ((increasing && step < 0) || (!increasing && step > 0)) {
            loopInfo.tripCount = 0;
            return;
        }

        if (increasing) {
            if (start >= end) {
                loopInfo.tripCount = 0;
            } else {
                int diff = end - start;
                loopInfo.tripCount = (diff + step - 1) / step;
            }
        } else {
            if (start <= end) {
                loopInfo.tripCount = 0;
            } else {
                int diff = start - end;
                loopInfo.tripCount = (diff - step - 1) / (-step);
            }
        }
    }

    private void optimizeLoops() {
        for (LLVMBasicBlockRef header : loopHeaders) {
            LoopInfo loopInfo = loopInfoMap.get(header);

            if (loopInfo.tripCount == 0) {
                optimizeUnreachableLoop(loopInfo);
                optimized = true;
            } else if (loopInfo.tripCount == 1) {
                optimizeSingleIterationLoop(loopInfo);
                optimized = true;
            }
        }
    }

    private void optimizeUnreachableLoop(LoopInfo loopInfo) {
        LLVMBasicBlockRef header = loopInfo.header;
        LLVMValueRef headerTerminator = LLVMGetBasicBlockTerminator(header);

        LLVMBasicBlockRef enterBlock = null;
        for (LLVMBasicBlockRef pred : findPredecessors(header)) {
            if (!loopInfo.body.contains(pred)) {
                enterBlock = pred;
                break;
            }
        }

        if (enterBlock != null) {
            LLVMValueRef enterTerminator = LLVMGetBasicBlockTerminator(enterBlock);
            if (enterTerminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(enterTerminator);
                if (numSuccessors == 1) {
                    LLVMBasicBlockRef exitBlock = findLoopExit(loopInfo);
                    if (exitBlock != null) {
                        LLVMSetSuccessor(enterTerminator, 0, exitBlock);
                    }
                } else if (numSuccessors == 2) {
                    LLVMBasicBlockRef falseBranch = LLVMGetSuccessor(enterTerminator, 1);
                    if (falseBranch.equals(header)) {
                        LLVMBasicBlockRef trueBranch = LLVMGetSuccessor(enterTerminator, 0);
                        LLVMSetSuccessor(enterTerminator, 0, trueBranch);
                        LLVMSetSuccessor(enterTerminator, 1, trueBranch);
                    } else {
                        LLVMBasicBlockRef otherBranch = falseBranch.equals(header) ?
                                LLVMGetSuccessor(enterTerminator, 0) : falseBranch;
                        LLVMSetSuccessor(enterTerminator, 0, otherBranch);
                        LLVMSetSuccessor(enterTerminator, 1, otherBranch);
                    }
                }
            }
        }

        blocksToRemove.add(header);
        blocksToRemove.addAll(loopInfo.body);
    }

    private void optimizeSingleIterationLoop(LoopInfo loopInfo) {
        LLVMBasicBlockRef header = loopInfo.header;
        LLVMValueRef terminator = LLVMGetBasicBlockTerminator(header);

        LLVMBasicBlockRef exitBlock = findLoopExit(loopInfo);
        if (exitBlock != null) {
            LLVMBasicBlockRef nextBlock = cfg.get(header).get(0);
            LLVMBasicBlockRef currentBlock = LLVMGetInstructionParent(terminator);
            LLVMPositionBuilderAtEnd(builder, currentBlock);
            LLVMBuildBr(builder, nextBlock);
            LLVMInstructionEraseFromParent(terminator);

            for (LLVMBasicBlockRef pred : findPredecessors(header)) {
                LLVMValueRef predTerm = LLVMGetBasicBlockTerminator(pred);
                int numSuccessors = LLVMGetNumSuccessors(predTerm);
                if (numSuccessors == 1) {
                    LLVMSetSuccessor(predTerm, 0, nextBlock);
                } else if (numSuccessors == 2) {
                    if (LLVMGetSuccessor(predTerm, 0) == header) {
                            LLVMSetSuccessor(predTerm, 0, nextBlock);
                    }
                    if (LLVMGetSuccessor(predTerm, 1) == header) {
                        LLVMSetSuccessor(predTerm, 1, nextBlock);
                    }
                }
            }

            LLVMBasicBlockRef firstBodyBlock = cfg.get(header).get(0);
            for (LLVMBasicBlockRef bb : loopInfo.body) {
                if (!bb.equals(header) && !bb.equals(firstBodyBlock)) {
                    blocksToRemove.add(bb);
                }
            }
        }
    }

    private LLVMBasicBlockRef findLoopExit(LoopInfo loopInfo) {
        for (LLVMBasicBlockRef bb : loopInfo.body) {
            for (LLVMBasicBlockRef succ : cfg.get(bb)) {
                if (!loopInfo.body.contains(succ) && !succ.equals(loopInfo.header)) {
                    return succ;
                }
            }
        }

        for (LLVMBasicBlockRef succ : cfg.get(loopInfo.header)) {
            if (!loopInfo.body.contains(succ)) {
                return succ;
            }
        }

        return null;
    }

    private void removeMarkedBlocks() {
        for (LLVMBasicBlockRef block : blocksToRemove) {
            LLVMValueRef inst = LLVMGetFirstInstruction(block);
            while (inst != null) {
                LLVMValueRef next = LLVMGetNextInstruction(inst);
                LLVMInstructionEraseFromParent(inst);
                inst = next;
            }

            LLVMRemoveBasicBlockFromParent(block);
        }
    }

    private void collectConstants() {
        constValues.clear();

        for (LLVMValueRef global = LLVMGetFirstGlobal(module);
             global != null;
             global = LLVMGetNextGlobal(global)) {

            if (LLVMIsGlobalConstant(global) != 0) {
                String name = LLVMGetValueName(global).getString();
                LLVMValueRef init = LLVMGetInitializer(global);
                if (LLVMIsAConstantInt(init) != null) {
                    int value = (int) LLVMConstIntGetZExtValue(init);
                    constValues.put(name, value);
                }
            }
        }

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
             bb != null;
             bb = LLVMGetNextBasicBlock(bb)) {

            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb);
                 inst != null;
                 inst = LLVMGetNextInstruction(inst)) {

                if (LLVMIsAConstant(inst) != null && LLVMIsAInstruction(inst) != null) {
                    String name = LLVMGetValueName(inst).getString();
                    if (name != null && !name.isEmpty()) {
                        if (LLVMIsAConstantInt(inst) != null) {
                            constValues.put(name, (int) LLVMConstIntGetZExtValue(inst));
                        }
                    }
                }
            }
        }
    }

    private int getConstantValue(LLVMValueRef value) {
        if (LLVMIsAConstantInt(value) != null) {
            return (int) LLVMConstIntGetZExtValue(value);
        }
        String name = LLVMGetValueName(value).getString();
        if (name != null && constValues.containsKey(name)) {
            return constValues.get(name);
        }
        return 0;
    }
}