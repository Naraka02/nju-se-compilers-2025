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
        foldConstantBranches();
        removeUnreachableBlocks();
        removeRedundantBranches();
    }

    private void foldConstantBranches() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;

            int opcode = LLVMGetInstructionOpcode(terminator);
            if (opcode == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                if (numSuccessors == 1) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, 0);
                    if (succ == bb) {
                        LLVMInstructionEraseFromParent(terminator);
                        optimized = true;
                    }
                } else if (numSuccessors == 2) {
                    LLVMValueRef cond = LLVMGetOperand(terminator, 0);
                    if (LLVMIsAConstantInt(cond) != null) {
                        long condValue = LLVMConstIntGetZExtValue(cond);
                        LLVMBasicBlockRef target = (condValue != 0)
                                ? LLVMGetSuccessor(terminator, 0)
                                : LLVMGetSuccessor(terminator, 1);

                        LLVMBuilderRef builder = LLVMCreateBuilder();
                        LLVMPositionBuilderAtEnd(builder, bb);
                        LLVMBuildBr(builder, target);
                        LLVMInstructionEraseFromParent(terminator);
                        optimized = true;
                    }
                }
            }
        }
    }

    private void removeUnreachableBlocks() {
        Set<LLVMBasicBlockRef> reachableBlocks = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();

        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(mainFunc);
        if (entry != null) {
            queue.add(entry);
            reachableBlocks.add(entry);
        }

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef bb = queue.poll();
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;

            int numSuccessors = LLVMGetNumSuccessors(terminator);
            for (int i = 0; i < numSuccessors; i++) {
                LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                if (succ != null && !reachableBlocks.contains(succ)) {
                    reachableBlocks.add(succ);
                    queue.add(succ);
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
            optimized = true;
        }
    }

    private void removeRedundantBranches() {
        boolean changed;
        do {
            changed = false;
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
                if (terminator == null || LLVMGetInstructionOpcode(terminator) != LLVMBr)
                    continue;

                int numSuccessors = LLVMGetNumSuccessors(terminator);
                if (numSuccessors != 1) continue;

                LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
                LLVMValueRef targetTerminator = (target != null) ? LLVMGetBasicBlockTerminator(target) : null;

                if (targetTerminator != null &&
                        LLVMGetInstructionOpcode(targetTerminator) == LLVMBr &&
                        LLVMCountBasicBlockInstructions(target) == 1) {

                    int targetSuccCount = LLVMGetNumSuccessors(targetTerminator);
                    if (targetSuccCount == 1) {
                        LLVMBasicBlockRef newTarget = LLVMGetSuccessor(targetTerminator, 0);

                        LLVMSetSuccessor(terminator, 0, newTarget);
                        changed = true;
                        optimized = true;
                    }
                }
            }
            if (changed) removeUnreachableBlocks();
        } while (changed);
    }

    private int LLVMCountBasicBlockInstructions(LLVMBasicBlockRef target) {
        int count = 0;
        for (LLVMValueRef inst = LLVMGetFirstInstruction(target); inst != null; inst = LLVMGetNextInstruction(inst)) {
            count++;
        }
        return count;
    }
}