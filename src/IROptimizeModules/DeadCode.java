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
        removeRedundantBranches(); // 新增冗余跳转消除
    }

    // 常量条件分支优化
    private void markUnreachableBlocks() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;

            int opcode = LLVMGetInstructionOpcode(terminator);

            // 处理条件分支
            if (opcode == LLVMBr && LLVMGetNumOperands(terminator) == 3) {
                LLVMValueRef cond = LLVMGetOperand(terminator, 0);
                if (LLVMIsAConstantInt(cond) != null) {
                    long condValue = LLVMConstIntGetZExtValue(cond);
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
    }

    // 不可达块删除
    private void removeUnreachableBlocks() {
        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(mainFunc);
        if (entry == null) return;

        Set<LLVMBasicBlockRef> reachableBlocks = new HashSet<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(entry);
        reachableBlocks.add(entry);

        // 可达性分析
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

        // 安全删除不可达块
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
            removeBasicBlock(block);
            optimized = true;
        }
    }

    // 新增：冗余跳转消除
    private void removeRedundantBranches() {
        boolean changed;
        do {
            changed = false;

            // 第一遍：消除连续无条件跳转
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
                if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                    int numSuccessors = LLVMGetNumSuccessors(terminator);

                    // 处理无条件跳转
                    if (numSuccessors == 1) {
                        LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);
                        LLVMValueRef targetTerminator = LLVMGetBasicBlockTerminator(target);

                        // 如果目标块也是无条件跳转，直接跳转到最终目标
                        if (targetTerminator != null &&
                                LLVMGetInstructionOpcode(targetTerminator) == LLVMBr &&
                                LLVMGetNumSuccessors(targetTerminator) == 1) {

                            LLVMBasicBlockRef finalTarget = LLVMGetSuccessor(targetTerminator, 0);

                            // 避免创建自循环
                            if (finalTarget != bb) {
                                LLVMBuilderRef builder = LLVMCreateBuilder();
                                LLVMPositionBuilderAtEnd(builder, bb);
                                LLVMBuildBr(builder, finalTarget);
                                LLVMInstructionEraseFromParent(terminator);
                                changed = true;
                                optimized = true;
                            }
                        }
                    }
                }
            }

            // 第二遍：合并相同目标的条件分支
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
                if (terminator != null &&
                        LLVMGetInstructionOpcode(terminator) == LLVMBr &&
                        LLVMGetNumOperands(terminator) == 3) {

                    LLVMBasicBlockRef trueTarget = LLVMGetSuccessor(terminator, 0);
                    LLVMBasicBlockRef falseTarget = LLVMGetSuccessor(terminator, 1);

                    // 如果两个分支目标相同，转换为无条件跳转
                    if (trueTarget.equals(falseTarget)) {
                        LLVMBuilderRef builder = LLVMCreateBuilder();
                        LLVMPositionBuilderAtEnd(builder, bb);
                        LLVMBuildBr(builder, trueTarget);
                        LLVMInstructionEraseFromParent(terminator);
                        changed = true;
                        optimized = true;
                    }
                }
            }

            // 第三遍：删除空的基本块（仅包含无条件跳转）
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                LLVMValueRef firstInst = LLVMGetFirstInstruction(bb);
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);

                // 如果块中只有一条无条件跳转指令
                if (firstInst != null && firstInst == terminator &&
                        LLVMGetInstructionOpcode(terminator) == LLVMBr &&
                        LLVMGetNumSuccessors(terminator) == 1) {

                    LLVMBasicBlockRef target = LLVMGetSuccessor(terminator, 0);

                    // 重定向所有前驱到目标块
                    boolean canRemove = redirectPredecessors(bb, target);

                    if (canRemove) {
                        removeBasicBlock(bb);
                        changed = true;
                        optimized = true;
                    }
                }
            }
        } while (changed); // 直到没有变化为止
    }

    // 重定向所有前驱到新目标
    private boolean redirectPredecessors(LLVMBasicBlockRef bb, LLVMBasicBlockRef newTarget) {
        List<LLVMBasicBlockRef> preds = new ArrayList<>();

        // 收集所有前驱块
        for (LLVMBasicBlockRef pred = LLVMGetFirstBasicBlock(mainFunc); pred != null; pred = LLVMGetNextBasicBlock(pred)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(pred);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    if (LLVMGetSuccessor(terminator, i) == bb) {
                        preds.add(pred);
                        break;
                    }
                }
            }
        }

        // 重定向前驱
        for (LLVMBasicBlockRef pred : preds) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(pred);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    if (LLVMGetSuccessor(terminator, i) == bb) {
                        LLVMSetSuccessor(terminator, i, newTarget);
                    }
                }
            }
        }

        // 检查是否所有前驱都已重定向（避免删除入口块）
        return !preds.isEmpty() && bb != LLVMGetEntryBasicBlock(mainFunc);
    }

    // 安全删除基本块
    private void removeBasicBlock(LLVMBasicBlockRef block) {
        // 删除块内所有指令
        LLVMValueRef inst = LLVMGetFirstInstruction(block);
        while (inst != null) {
            LLVMValueRef next = LLVMGetNextInstruction(inst);
            LLVMInstructionEraseFromParent(inst);
            inst = next;
        }

        // 删除基本块
        LLVMRemoveBasicBlockFromParent(block);
    }
}