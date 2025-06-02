package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;
import static org.bytedeco.llvm.global.LLVM.LLVMRemoveBasicBlockFromParent;

public class DeadCode {
    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef moduleRef;
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public DeadCode(LLVMModuleRef moduleRef) {
        this.moduleRef = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
    }

    public void run() {
        optimized = false;
        boolean changed;
        do {
            changed = markUnreachableBlocks();
            while (removeUnreachableBlocks()) {
                changed = true;
            }
            changed |= removeRedundantBranches();
            changed |= mergeSinglePredecessorBlocks();
            if (changed) optimized = true;
        } while (changed);
    }

    private boolean removeRedundantBranches() {
        boolean localOpt = false;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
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
                    localOpt = true;
                }
            }
        }

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
            if (term == null) continue;
            if (LLVMGetNumSuccessors(term) == 1) {
                LLVMValueRef first = LLVMGetFirstInstruction(bb);
                if (first != null && first.equals(term) && LLVMGetNextInstruction(first) == null) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(term, 0);
                    if (succ != null && !succ.equals(bb) && hasPred(bb)) {
                        LLVMReplaceAllUsesWith(LLVMBasicBlockAsValue(bb), LLVMBasicBlockAsValue(succ));
                        LLVMInstructionEraseFromParent(term);
                        LLVMRemoveBasicBlockFromParent(bb);
                        localOpt = true;
                    }
                }
            }
        }
        optimized = optimized || localOpt;
        return localOpt;
    }

    private boolean hasPred(LLVMBasicBlockRef bb) {
        for (LLVMBasicBlockRef pred = LLVMGetFirstBasicBlock(mainFunc); pred != null; pred = LLVMGetNextBasicBlock(pred)) {
            LLVMValueRef term = LLVMGetBasicBlockTerminator(pred);
            if (term != null) {
                int numSucc = LLVMGetNumSuccessors(term);
                for (int i = 0; i < numSucc; i++) {
                    if (LLVMGetSuccessor(term, i).equals(bb)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private boolean markUnreachableBlocks() {
        boolean localOpt = false;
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
                localOpt = true;
            }
        }
        optimized = optimized || localOpt;
        return localOpt;
    }

    private boolean removeUnreachableBlocks() {
        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(mainFunc);
        if (entry == null) return false;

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

        boolean localOpt = false;
        for (LLVMBasicBlockRef block : blocksToRemove) {
            LLVMRemoveBasicBlockFromParent(block);
            localOpt = true;
        }
        optimized = optimized || localOpt;
        return localOpt;
    }

    private boolean mergeSinglePredecessorBlocks() {
        boolean localOpt = false;
        Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> predMap = new HashMap<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
            if (term != null) {
                int numSucc = LLVMGetNumSuccessors(term);
                for (int i = 0; i < numSucc; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(term, i);
                    predMap.computeIfAbsent(succ, k -> new ArrayList<>()).add(bb);
                }
            }
        }
        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(mainFunc);
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            if (bb.equals(entry)) continue;
            List<LLVMBasicBlockRef> preds = predMap.get(bb);
            if (preds != null && preds.size() == 1) {
                LLVMBasicBlockRef predBB = preds.get(0);
                LLVMValueRef predTerm = LLVMGetBasicBlockTerminator(predBB);
                if (predTerm == null) continue;
                if (LLVMGetInstructionOpcode(predTerm) == LLVMBr && LLVMGetNumSuccessors(predTerm) == 1) {
                    LLVMInstructionRemoveFromParent(predTerm);
                    LLVMBuilderRef builder = LLVMCreateBuilder();
                    LLVMPositionBuilderAtEnd(builder, predBB);
                    List<LLVMValueRef> instructionsToMove = new ArrayList<>();
                    for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                        instructionsToMove.add(inst);
                    }
                    for (LLVMValueRef inst : instructionsToMove) {
                        LLVMInstructionRemoveFromParent(inst);
                        LLVMInsertIntoBuilderWithName(builder, inst, LLVMGetValueName(inst).getString());
                    }
                    localOpt = true;
                }
            }
        }
        return localOpt;
    }
}

