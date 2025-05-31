package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;
import static org.bytedeco.llvm.global.LLVM.LLVMRemoveBasicBlockFromParent;

public class DeadCode {
    private final LLVMValueRef mainFunc;
    private final Map<LLVMBasicBlockRef, Set<LLVMBasicBlockRef>> preds = new HashMap<>();
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public DeadCode(LLVMValueRef mainFunc) {
        this.mainFunc = mainFunc;
    }

    public void run() {
        optimized = false;
        preds.clear();
        markUnreachableBlocks();
        removeUnreachableBlocks();
        removeRedundantBranches();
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
                    LLVMBuildBr(builder, target);
                    LLVMInstructionEraseFromParent(terminator);
                    optimized = true;
                }
            }
        }
    }

    private void removeUnreachableBlocks() {
        Set<LLVMBasicBlockRef> reachableBlocks = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(LLVMGetEntryBasicBlock(mainFunc));
        reachableBlocks.add(LLVMGetEntryBasicBlock(mainFunc));

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef bb = queue.poll();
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

        List<LLVMBasicBlockRef> blocksToRemove = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            if (!reachableBlocks.contains(bb)) {
                blocksToRemove.add(bb);
            }
        }

        for (LLVMBasicBlockRef block : blocksToRemove) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(block); inst != null; inst = LLVMGetNextInstruction(inst)) {
                LLVMInstructionEraseFromParent(inst);
            }
            LLVMRemoveBasicBlockFromParent(block);
            optimized = true;
        }
    }

    private void removeRedundantBranches() {
        Deque<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(LLVMGetEntryBasicBlock(mainFunc));
        Map<LLVMBasicBlockRef, Boolean> visited = new HashMap<>();

        while (!queue.isEmpty()) {
            getPreds();
            LLVMBasicBlockRef bb = queue.poll();
            if (visited.getOrDefault(bb, false)) {
                continue;
            }
            visited.put(bb, true);
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                if (numSuccessors == 1) {
                    LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
                    if (preds.get(target).size() == 1) {
                        LLVMInstructionEraseFromParent(terminator);
                        List<LLVMValueRef> instToMove = new ArrayList<>();
                        for (LLVMValueRef inst = LLVMGetFirstInstruction(target); inst != null; inst = LLVMGetNextInstruction(inst)) {
                            instToMove.add(inst);
                        }
                        LLVMBuilderRef builder = LLVMCreateBuilder();
                        LLVMPositionBuilderAtEnd(builder, bb);
                        for (LLVMValueRef inst : instToMove) {
                            LLVMInstructionRemoveFromParent(inst);
                            LLVMInsertIntoBuilderWithName(builder, inst, LLVMGetValueName(inst).getString());
                        }
                        LLVMRemoveBasicBlockFromParent(target);
                        queue.add(bb);
                        visited.put(bb, false);
                        optimized = true;
                    } else {
//                        LLVMValueRef firstInst = LLVMGetFirstInstruction(target);
//                        if (LLVMGetInstructionOpcode(firstInst) == LLVMBr && LLVMGetNumSuccessors(firstInst) == 1) {
//                            LLVMSetSuccessor(terminator, 0, LLVMGetSuccessor(firstInst, 0));
//                            optimized = true;
//                        }
                        queue.add(LLVMGetSuccessor(terminator, 0));
                    }
                } else if (numSuccessors == 2) {
                    LLVMBasicBlockRef trueBlock = LLVMGetSuccessor(terminator, 0);
                    LLVMBasicBlockRef falseBlock = LLVMGetSuccessor(terminator, 1);
                    LLVMValueRef firstInst = LLVMGetFirstInstruction(trueBlock);
                    if (LLVMGetInstructionOpcode(firstInst) == LLVMBr && LLVMGetNumSuccessors(firstInst) == 1) {
                        LLVMSetSuccessor(terminator, 0, LLVMGetSuccessor(firstInst, 0));
                        optimized = true;
                    }
                    firstInst = LLVMGetFirstInstruction(falseBlock);
                    if (LLVMGetInstructionOpcode(firstInst) == LLVMBr && LLVMGetNumSuccessors(firstInst) == 1) {
                        LLVMSetSuccessor(terminator, 1, LLVMGetSuccessor(firstInst, 0));
                        optimized = true;
                    }
                    if (LLVMGetSuccessor(terminator, 0).equals(LLVMGetSuccessor(terminator, 1))) {
                        LLVMBuilderRef builder = LLVMCreateBuilder();
                        LLVMInstructionEraseFromParent(terminator);
                        LLVMPositionBuilderAtEnd(builder, bb);
                        LLVMBuildBr(builder, LLVMGetSuccessor(terminator, 0));
                        queue.add(LLVMGetSuccessor(terminator, 0));
                        continue;
                    }
                    queue.add(LLVMGetSuccessor(terminator, 0));
                    queue.add(LLVMGetSuccessor(terminator, 1));
                }
            }
        }

        getPreds();
        List<LLVMBasicBlockRef> toRemove = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            getPreds();
            LLVMValueRef firstInst = LLVMGetFirstInstruction(bb);
            if (LLVMGetInstructionOpcode(firstInst) == LLVMBr && LLVMGetNumSuccessors(firstInst) == 1) {
                System.out.println(LLVMGetBasicBlockName(bb).getString());
                Set<LLVMBasicBlockRef> pred = preds.get(bb);
                for (LLVMBasicBlockRef predBlock : pred) {
                    LLVMValueRef lastInst = LLVMGetLastInstruction(predBlock);
                    LLVMSetSuccessor(lastInst, 0, LLVMGetSuccessor(firstInst, 0));
                    System.out.println(LLVMGetBasicBlockName(predBlock).getString());
                }
                toRemove.add(bb);
                System.out.println();
            }
        }
        for (LLVMBasicBlockRef bb : toRemove) {
            LLVMRemoveBasicBlockFromParent(bb);
        }

    }

    private void getPreds() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    preds.computeIfAbsent(succ, k -> new HashSet<>()).add(bb);
                }
            }
        }
    }
}
