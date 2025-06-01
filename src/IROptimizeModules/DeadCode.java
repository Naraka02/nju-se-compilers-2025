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
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
             bb != null;
             bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;
            int numSuccessors = LLVMGetNumSuccessors(terminator);
            if (numSuccessors == 2) {
                LLVMBasicBlockRef succ0 = LLVMGetSuccessor(terminator, 0);
                LLVMBasicBlockRef succ1 = LLVMGetSuccessor(terminator, 1);
                if (succ0 != null && succ0.equals(succ1)) {
                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMPositionBuilderAtEnd(builder, bb);
                    LLVMBuildBr(builder, succ0);
                    LLVMDisposeBuilder(builder);
                    LLVMInstructionEraseFromParent(terminator);
                    optimized = true;
                }
            }
        }

        // collapse trivial blocks with only an unconditional branch
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
             bb != null;
             bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
            if (term == null) continue;
            if (LLVMGetNumSuccessors(term) == 1) {
                // empty block: only terminator
                LLVMValueRef first = LLVMGetFirstInstruction(bb);
                if (first != null && first.equals(term) && LLVMGetNextInstruction(first) == null) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(term, 0);
                    // redirect all uses
                    LLVMReplaceAllUsesWith(LLVMBasicBlockAsValue(bb), LLVMBasicBlockAsValue(succ));
                    LLVMInstructionEraseFromParent(term);
                    LLVMRemoveBasicBlockFromParent(bb);
                    optimized = true;
                }
            }
        }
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

