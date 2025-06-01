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
        boolean changed;
        do {
            changed = false;
            List<LLVMBasicBlockRef> blocksToRemove = new ArrayList<>();
            Map<LLVMBasicBlockRef, LLVMBasicBlockRef> redirectMap = new HashMap<>();
            // 收集所有只包含一个无条件跳转的基本块
            for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(mainFunc); block != null; block = LLVMGetNextBasicBlock(block)) {
                if (isSingleBranchBLock(block)) {
                    LLVMValueRef terminator = LLVMGetBasicBlockTerminator(block);
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, 0);
                    redirectMap.put(block, succ);
                    blocksToRemove.add(block);
                }
            }
            // 重定向所有指向这些块的跳转
            for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(mainFunc); block != null; block = LLVMGetNextBasicBlock(block)) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(block);
                if (terminator == null) continue;
                int numSucc = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSucc; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    if (redirectMap.containsKey(succ)) {
                        LLVMSetSuccessor(terminator, i, redirectMap.get(succ));
                        changed = true;
                    }
                }
            }
            // 删除冗余块
            for (LLVMBasicBlockRef block : blocksToRemove) {
                LLVMRemoveBasicBlockFromParent(block);
                changed = true;
            }
        } while (changed);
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

