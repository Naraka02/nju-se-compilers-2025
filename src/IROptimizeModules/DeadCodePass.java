package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;
import static org.bytedeco.llvm.global.LLVM.LLVMRemoveBasicBlockFromParent;

public class DeadCodePass {
    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef moduleRef;
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public DeadCodePass(LLVMModuleRef moduleRef) {
        this.moduleRef = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
    }

    public void run() {
        optimized = false;
        checkBranches();
        removeUnreachableBlocks();
        removeTrivialBranches();
        removeUnreachableBlocks();
        removeTrivialBlocks();
    }

    private void checkBranches() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (LLVMIsABranchInst(terminator) == null) continue;

            int numSuccessors = LLVMGetNumSuccessors(terminator);
            if (numSuccessors == 2) {
                LLVMValueRef cond = LLVMGetOperand(terminator, 0);
                if (LLVMIsConstant(cond) != 0) {
                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMBasicBlockRef trueBlock = LLVMGetSuccessor(terminator, 0);
                    LLVMBasicBlockRef falseBlock = LLVMGetSuccessor(terminator, 1);
                    boolean condValue = LLVMConstIntGetZExtValue(cond) != 0;

                    LLVMInstructionEraseFromParent(terminator);
                    LLVMPositionBuilderAtEnd(builder, bb);
                    if (condValue) {
                        LLVMBuildBr(builder, trueBlock);
                    } else {
                        LLVMBuildBr(builder, falseBlock);
                    }

                    optimized = true;
                }
            }
        }
    }

    private void removeUnreachableBlocks() {
        List<LLVMBasicBlockRef> unreachableBlocks = getUnreachableBlocks();
        for (LLVMBasicBlockRef bb : unreachableBlocks) {
            LLVMDeleteBasicBlock(bb);
            optimized = true;
        }
        if (!getUnreachableBlocks().isEmpty()) {
            removeUnreachableBlocks();
        }
    }

    private List<LLVMBasicBlockRef> getUnreachableBlocks() {
        List<LLVMBasicBlockRef> unreachableBlocks = new ArrayList<>();
        Set<LLVMBasicBlockRef> reachableBlocks = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(LLVMGetFirstBasicBlock(mainFunc));

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef current = queue.poll();
            reachableBlocks.add(current);
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(current);
            if (LLVMIsABranchInst(terminator) != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef successor = LLVMGetSuccessor(terminator, i);
                    if (successor != null && !reachableBlocks.contains(successor)) {
                        queue.add(successor);
                    }
                }
            }
        }

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            if (!reachableBlocks.contains(bb)) {
                unreachableBlocks.add(bb);
            }
        }

        return unreachableBlocks;
    }

    private void removeTrivialBranches() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (LLVMIsABranchInst(terminator) == null) continue;

            if (LLVMGetNumSuccessors(terminator) == 1) {
                LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
                if (getPredecessorsCount(target) == 1) {
                    List<LLVMValueRef> instructionsToMove = new ArrayList<>();
                    for (LLVMValueRef inst = LLVMGetFirstInstruction(target); inst != null; inst = LLVMGetNextInstruction(inst)) {
                        instructionsToMove.add(inst);
                    }
                    LLVMInstructionRemoveFromParent(terminator);

                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMPositionBuilderAtEnd(builder, bb);

                    for (LLVMValueRef inst : instructionsToMove) {
                        LLVMInstructionRemoveFromParent(inst);
                        LLVMInsertIntoBuilder(builder, inst);
                    }
                    optimized = true;
                }
            }
        }
    }

    private void removeTrivialBlocks() {
        List<LLVMBasicBlockRef> trivialBlocks = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            if (bb.equals(LLVMGetFirstBasicBlock(mainFunc))) continue;
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            LLVMValueRef firstInst = LLVMGetFirstInstruction(bb);
            if (terminator.equals(firstInst) && LLVMGetNumSuccessors(terminator) == 1) {
                trivialBlocks.add(bb);
            }
        }

        for (LLVMBasicBlockRef bb : trivialBlocks) {

            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
            LLVMReplaceAllUsesWith(LLVMBasicBlockAsValue(bb), LLVMBasicBlockAsValue(target));
            LLVMInstructionEraseFromParent(terminator);
            LLVMRemoveBasicBlockFromParent(bb);
            optimized = true;
        }
    }

    private int getPredecessorsCount(LLVMBasicBlockRef block) {
        int count = 0;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    if (LLVMGetSuccessor(terminator, i).equals(block)) {
                        count++;
                    }
                }
            }
        }
        return count;
    }
}

