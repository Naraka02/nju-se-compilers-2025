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
        Set<LLVMBasicBlockRef> visited = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(LLVMGetEntryBasicBlock(mainFunc));

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef bb = queue.poll();
            if (!visited.add(bb)) continue;

            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);

                if (numSuccessors == 1) {
                    LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
                    LLVMValueRef firstInst = LLVMGetFirstInstruction(target);
                    if (firstInst != null && LLVMGetInstructionOpcode(firstInst) == LLVMBr && LLVMGetNumSuccessors(firstInst) == 1) {
                        LLVMSetSuccessor(terminator, 0, LLVMGetSuccessor(firstInst, 0));
                        optimized = true;
                    }
                    queue.add(LLVMGetSuccessor(terminator, 0));
                } else if (numSuccessors == 2) {
                    LLVMBasicBlockRef trueBlock = LLVMGetSuccessor(terminator, 0);
                    LLVMBasicBlockRef falseBlock = LLVMGetSuccessor(terminator, 1);

                    if (trueBlock.equals(falseBlock)) {
                        LLVMBuilderRef builder = LLVMCreateBuilder();
                        LLVMPositionBuilderAtEnd(builder, bb);
                        LLVMBuildBr(builder, trueBlock);
                        LLVMInstructionEraseFromParent(terminator);
                        LLVMDisposeBuilder(builder);
                        optimized = true;
                        queue.add(trueBlock);
                        continue;
                    }

                    LLVMValueRef firstInstTrue = LLVMGetFirstInstruction(trueBlock);
                    if (firstInstTrue != null && LLVMGetInstructionOpcode(firstInstTrue) == LLVMBr && LLVMGetNumSuccessors(firstInstTrue) == 1) {
                        LLVMSetSuccessor(terminator, 0, LLVMGetSuccessor(firstInstTrue, 0));
                        optimized = true;
                    }
                    LLVMValueRef firstInstFalse = LLVMGetFirstInstruction(falseBlock);
                    if (firstInstFalse != null && LLVMGetInstructionOpcode(firstInstFalse) == LLVMBr && LLVMGetNumSuccessors(firstInstFalse) == 1) {
                        LLVMSetSuccessor(terminator, 1, LLVMGetSuccessor(firstInstFalse, 0));
                        optimized = true;
                    }
                    queue.add(LLVMGetSuccessor(terminator, 0));
                    queue.add(LLVMGetSuccessor(terminator, 1));
                }
            }
        }
    }
}
