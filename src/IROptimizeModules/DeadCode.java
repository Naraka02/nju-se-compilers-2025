package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;
import static org.bytedeco.llvm.global.LLVM.LLVMRemoveBasicBlockFromParent;

public class DeadCode {
    private final LLVMValueRef mainFunc;
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public DeadCode(LLVMValueRef mainFunc) {
        this.mainFunc = mainFunc;
    }

    public void run() {
        optimized = false;
        markUnreachableBlocks();
        removeUnreachableBlocks();
        removeRedundantBranches();
    }

    private void removeRedundantBranches() {
        Map<LLVMBasicBlockRef, Integer> predCount = new HashMap<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;
            int numSuccessors = LLVMGetNumSuccessors(terminator);
            for (int i = 0; i < numSuccessors; i++) {
                LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                if (succ != null) {
                    predCount.put(succ, predCount.getOrDefault(succ, 0) + 1);
                }
            }
        }

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null || LLVMGetInstructionOpcode(terminator) != LLVMBr) continue;
            int numSuccessors = LLVMGetNumSuccessors(terminator);

            if (numSuccessors == 1) {
                LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
                if (predCount.getOrDefault(target, 0) == 1) {
                    LLVMInstructionRemoveFromParent(terminator);
                    List<LLVMValueRef> instructionsToMove = new ArrayList<>();
                    for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                        System.out.println("Moving instruction: " + LLVMPrintValueToString(inst).getString());
                        instructionsToMove.add(inst);
                    }
                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMPositionBuilderAtEnd(builder, bb);
//                    for (LLVMValueRef inst : instructionsToMove) {
//                        LLVMInstructionRemoveFromParent(inst);
//                        LLVMInsertIntoBuilder(builder, inst);
//                    }
                    removeUnreachableBlocks();
                    optimized = true;
                    return;
                }

                if (countInstructions(target) == 1) {
                    LLVMValueRef firstInst = LLVMGetFirstInstruction(target);
                    if (LLVMGetInstructionOpcode(firstInst) == LLVMBr) {
                        LLVMInstructionRemoveFromParent(terminator);
                        LLVMBuilderRef builder = LLVMCreateBuilder();
                        LLVMPositionBuilderAtEnd(builder, bb);
                        if (LLVMGetNumSuccessors(firstInst) == 1) {
                            LLVMBuildBr(builder, LLVMGetSuccessor(firstInst, 0));
                        } else {
                            LLVMBuildCondBr(builder, LLVMGetOperand(firstInst, 0),
                                    LLVMGetSuccessor(firstInst, 0), LLVMGetSuccessor(firstInst, 1));
                        }
                        optimized = true;
                    }
                }
            } else if (numSuccessors == 2) {
                LLVMBasicBlockRef trueSucc = LLVMGetSuccessor(terminator, 0);
                LLVMBasicBlockRef falseSucc = LLVMGetSuccessor(terminator, 1);
                if (isSingleBranchBLock(trueSucc)) {
                    LLVMSetSuccessor(terminator, 0, LLVMGetSuccessor(LLVMGetFirstInstruction(trueSucc), 0));
                    optimized = true;
                }
                if (isSingleBranchBLock(falseSucc)) {
                    LLVMSetSuccessor(terminator, 1, LLVMGetSuccessor(LLVMGetFirstInstruction(falseSucc), 0));
                    optimized = true;
                }
            }
        }

    }

    private boolean isSingleBranchBLock(LLVMBasicBlockRef block) {
        if (block == null) return false;
        LLVMValueRef terminator = LLVMGetBasicBlockTerminator(block);
        if (terminator == null || LLVMGetInstructionOpcode(terminator) != LLVMBr) return false;
        int numSuccessors = LLVMGetNumSuccessors(terminator);
        return numSuccessors == 1 && countInstructions(block) == 1;
    }

    private int countInstructions(LLVMBasicBlockRef bb) {
        int count = 0;
        for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
            count++;
        }
        return count;
    }

    private void markUnreachableBlocks() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;
            int numSuccessors = LLVMGetNumSuccessors(terminator);
            if (numSuccessors == 2 && LLVMIsAConstantInt(LLVMGetOperand(terminator, 0)) != null) {
                long condValue = LLVMConstIntGetZExtValue(LLVMGetOperand(terminator, 0));
                LLVMBasicBlockRef target = (condValue != 0) ?
                        LLVMGetSuccessor(terminator, 0) :
                        LLVMGetSuccessor(terminator, 1);

                LLVMBuilderRef builder = LLVMCreateBuilder();
                LLVMPositionBuilderAtEnd(builder, bb);
                LLVMBuildBr(builder, target);
                LLVMInstructionEraseFromParent(terminator);
                optimized = true;
            }

        }
    }

    private void removeUnreachableBlocks() {
        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(mainFunc);
        if (entry == null) return;

        Set<LLVMBasicBlockRef> reachableBlocks = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(entry);
        reachableBlocks.add(entry);

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef bb = queue.poll();
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);

                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    if (succ != null && !reachableBlocks.contains(succ)) {
                        reachableBlocks.add(succ);
                        queue.add(succ);
                    }
                }
            }
        }

        List<LLVMBasicBlockRef> blocksToRemove = new ArrayList<>();
        LLVMBasicBlockRef current = LLVMGetFirstBasicBlock(mainFunc);
        while (current != null) {
            LLVMBasicBlockRef next = LLVMGetNextBasicBlock(current);
            if (!reachableBlocks.contains(current)) {
                blocksToRemove.add(current);
            }
            current = next;
        }

        for (LLVMBasicBlockRef block : blocksToRemove) {
            if (LLVMGetBasicBlockTerminator(block) == null) {
                LLVMBuilderRef builder = LLVMCreateBuilder();
                LLVMPositionBuilderAtEnd(builder, block);
                LLVMBuildRetVoid(builder);
                LLVMDisposeBuilder(builder);
            }

            LLVMValueRef inst = LLVMGetFirstInstruction(block);
            while (inst != null) {
                LLVMValueRef nextInst = LLVMGetNextInstruction(inst);
                LLVMInstructionEraseFromParent(inst);
                inst = nextInst;
            }

            LLVMRemoveBasicBlockFromParent(block);
            optimized = true;
        }
    }
}