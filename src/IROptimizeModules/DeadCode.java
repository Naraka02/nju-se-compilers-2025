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

            // 遍历所有基本块，查找并优化冗余跳转
            for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(mainFunc); block != null; block = LLVMGetNextBasicBlock(block)) {
                // 检查基本块是否只有一条终结指令
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(block);
                if (terminator == null) continue;

                // 优化情况1: 基本块只有一条无条件跳转指令 (br)
                if (isEmptyBlockWithUnconditionalBranch(block)) {
                    LLVMBasicBlockRef targetBlock = LLVMGetSuccessor(terminator, 0);

                    // 重定向所有指向该块的跳转到目标块
                    redirectPredecessors(block, targetBlock);
                    changed = true;
                    optimized = true;
                }

                // 优化情况2: 条件分支跳转到同一目标块
                if (LLVMGetInstructionOpcode(terminator) == LLVMBr && LLVMGetNumSuccessors(terminator) == 2) {
                    LLVMBasicBlockRef trueBlock = LLVMGetSuccessor(terminator, 0);
                    LLVMBasicBlockRef falseBlock = LLVMGetSuccessor(terminator, 1);

                    if (trueBlock == falseBlock) {
                        // 替换为无条件跳转
                        LLVMBuilderRef builder = LLVMCreateBuilder();
                        LLVMPositionBuilderAtEnd(builder, block);
                        LLVMBuildBr(builder, trueBlock);
                        LLVMInstructionEraseFromParent(terminator);
                        LLVMDisposeBuilder(builder);
                        changed = true;
                        optimized = true;
                    }
                }
            }

            // 移除已经没有前驱的冗余基本块
            removeUnusedBlocks();

        } while (changed);
    }

    // 检查一个块是否只包含一个无条件跳转指令
    private boolean isEmptyBlockWithUnconditionalBranch(LLVMBasicBlockRef block) {
        // 检查块是否只有一条指令
        LLVMValueRef firstInst = LLVMGetFirstInstruction(block);
        if (firstInst == null) return false;

        // 检查该指令是否是终结指令
        if (LLVMGetNextInstruction(firstInst) != null) return false;

        // 检查终结指令是否是无条件跳转
        int opcode = LLVMGetInstructionOpcode(firstInst);
        return opcode == LLVMBr && LLVMGetNumSuccessors(firstInst) == 1;
    }

    // 将所有指向fromBlock的跳转重定向到toBlock
    private void redirectPredecessors(LLVMBasicBlockRef fromBlock, LLVMBasicBlockRef toBlock) {
        if (fromBlock == toBlock) return;

        // 遍历所有基本块，找出所有前驱
        for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(mainFunc); block != null; block = LLVMGetNextBasicBlock(block)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(block);
            if (terminator == null) continue;

            int numSuccessors = LLVMGetNumSuccessors(terminator);
            for (int i = 0; i < numSuccessors; i++) {
                if (LLVMGetSuccessor(terminator, i) == fromBlock) {
                    LLVMSetSuccessor(terminator, i, toBlock);
                }
            }
        }
    }

    // 移除不再使用的基本块
    private void removeUnusedBlocks() {
        // 第一遍：标记所有可到达的块
        Set<LLVMBasicBlockRef> reachableBlocks = new HashSet<>();
        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(mainFunc);
        if (entry != null) {
            Queue<LLVMBasicBlockRef> workList = new LinkedList<>();
            workList.add(entry);
            reachableBlocks.add(entry);

            while (!workList.isEmpty()) {
                LLVMBasicBlockRef current = workList.poll();
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(current);
                if (terminator == null) continue;

                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef successor = LLVMGetSuccessor(terminator, i);
                    if (successor != null && !reachableBlocks.contains(successor)) {
                        reachableBlocks.add(successor);
                        workList.add(successor);
                    }
                }
            }
        }

        // 第二遍：移除不可达的块
        List<LLVMBasicBlockRef> blocksToRemove = new ArrayList<>();
        for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(mainFunc); block != null; block = LLVMGetNextBasicBlock(block)) {
            if (!reachableBlocks.contains(block)) {
                blocksToRemove.add(block);
            }
        }

        for (LLVMBasicBlockRef block : blocksToRemove) {
            // 清除块中的所有指令
            LLVMValueRef inst = LLVMGetFirstInstruction(block);
            while (inst != null) {
                LLVMValueRef next = LLVMGetNextInstruction(inst);
                LLVMInstructionEraseFromParent(inst);
                inst = next;
            }

            // 移除该块
            LLVMRemoveBasicBlockFromParent(block);
            optimized = true;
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

