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
        connectOneWayBranch();
    }

    private void connectOneWayBranch() {
        Map<LLVMBasicBlockRef, Integer> predCount = new HashMap<>();
        // 统计每个块的前驱数
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSucc = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSucc; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    predCount.put(succ, predCount.getOrDefault(succ, 0) + 1);
                }
            }
        }
        // 合并只有一个前驱和一个后继的块
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; ) {
            LLVMBasicBlockRef next = LLVMGetNextBasicBlock(bb);
            if (predCount.getOrDefault(bb, 0) == 1) {
                LLVMValueRef firstInst = LLVMGetFirstInstruction(bb);
                LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
                if (firstInst == terminator && terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr && LLVMGetNumSuccessors(terminator) == 1) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, 0);
                    // 找到唯一前驱
                    for (LLVMBasicBlockRef pred = LLVMGetFirstBasicBlock(mainFunc); pred != null; pred = LLVMGetNextBasicBlock(pred)) {
                        LLVMValueRef predTerm = LLVMGetBasicBlockTerminator(pred);
                        if (predTerm != null) {
                            int numSucc = LLVMGetNumSuccessors(predTerm);
                            for (int i = 0; i < numSucc; i++) {
                                if (LLVMGetSuccessor(predTerm, i).equals(bb)) {
                                    LLVMSetSuccessor(predTerm, i, succ);
                                    optimized = true;
                                }
                            }
                        }
                    }
                    LLVMDeleteBasicBlock(bb);
                }
            }
            bb = next;
        }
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
            LLVMDeleteBasicBlock(block);
            optimized = true;
        }
    }

    private void removeRedundantBranches() {
        Deque<LLVMBasicBlockRef> queue = new LinkedList<>();
        queue.add(LLVMGetEntryBasicBlock(mainFunc));
        Map<LLVMBasicBlockRef, Boolean> visited = new HashMap<>();

        while (!queue.isEmpty()) {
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
                    LLVMValueRef firstInst = LLVMGetFirstInstruction(target);
                    if (LLVMGetInstructionOpcode(firstInst) == LLVMBr && LLVMGetNumSuccessors(firstInst) == 1) {
                        LLVMBasicBlockRef nextTarget = LLVMGetSuccessor(firstInst, 0);
                        LLVMSetSuccessor(terminator, 0, nextTarget);
                        queue.add(bb);
                        visited.put(bb, false);
                        optimized = true;
                    } else {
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
    }
}
