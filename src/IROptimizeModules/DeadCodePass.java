package IROptimizeModules;

import org.bytedeco.llvm.LLVM.*;
import static org.bytedeco.llvm.global.LLVM.*;
import java.util.*;

public class DeadCodePass {

    LLVMBuilderRef builder = LLVMCreateBuilder();

    private Set<LLVMBasicBlockRef> reachable = new HashSet<>();
    private ArrayList<LLVMBasicBlockRef> tobeDelete = new ArrayList<>();
    private Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> successors = new HashMap<>();
    private Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> predecessors = new HashMap<>();
    private ArrayList<LLVMValueRef> instToMove = new ArrayList<>();
    private ArrayList<LLVMValueRef> connectInst = new ArrayList<>();
    private Set<LLVMValueRef> deadInst = new HashSet<>();

    public void run(LLVMModuleRef module) {
        reachable.clear();
        tobeDelete.clear();
        successors.clear();
        predecessors.clear();
        instToMove.clear();
        connectInst.clear();
        deadInst.clear();
        for (LLVMValueRef func = LLVMGetFirstFunction(module); func != null; func = LLVMGetNextFunction(func)) {
            if (LLVMCountBasicBlocks(func) == 1) {
                continue;
            }


            judgeBranch(func);

            removeDeadBlock(func);

            mergeBlocks(func);

            removeTrivialBranch(func);
            cutUnreachable(func);
        }

    }

    private void removeTrivialBranch(LLVMValueRef func) {
        tobeDelete.clear();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            if (bb.equals(LLVMGetFirstBasicBlock(func))) {
                continue;
            }
            if (isTrivial(bb)) {
                LLVMValueRef branchInst = LLVMGetFirstInstruction(bb);
                // System.out.println("parsing: " + LLVMGetBasicBlockName(bb).getString()+ " " +
                // LLVMPrintValueToString(branchInst).getString());
                LLVMValueRef target = LLVMGetOperand(branchInst, 0);
                LLVMValueRef stand = LLVMBasicBlockAsValue(bb);
                if (!target.equals(stand)) {
                    LLVMReplaceAllUsesWith(stand, target);
                    if (!tobeDelete.contains(bb)) {
                        tobeDelete.add(bb);
                    }
                }
                // System.out.println("parsing finish: " +
                // LLVMGetBasicBlockName(bb).getString());
            }
        }

        for (LLVMBasicBlockRef BB : tobeDelete) {
            LLVMRemoveBasicBlockFromParent(BB);
        }
    }

    private boolean isTrivial(LLVMBasicBlockRef block) {
        LLVMValueRef inst = LLVMGetFirstInstruction(block);
        if (LLVMIsABranchInst(inst) != null && LLVMGetNumOperands(inst) == 1) {
            return true;
        }
        return false;
    }

    private void cutUnreachable(LLVMValueRef func) {
        deadInst.clear();
        boolean sig = false;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                if (sig) {
                    deadInst.add(inst);
                }
                if (LLVMIsABranchInst(inst) != null || LLVMIsAReturnInst(inst) != null) {
                    if (LLVMGetNextInstruction(inst) != null) {
                        sig = true;
                    }
                }
            }
            sig = false;
        }
        if (!deadInst.isEmpty()) {
            for (LLVMValueRef inst : deadInst) {
                LLVMInstructionEraseFromParent(inst);
            }
        }
    }

    private void judgeBranch(LLVMValueRef func) {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef inst = LLVMGetBasicBlockTerminator(bb);
            if (LLVMIsABranchInst(inst) != null) {
                if (LLVMGetNumOperands(inst) == 1) {
                    continue;
                }
                LLVMBasicBlockRef trueBlock = LLVMGetSuccessor(inst, 0);
                LLVMBasicBlockRef falseBlock = LLVMGetSuccessor(inst, 1);
                LLVMValueRef cond = LLVMGetOperand(inst, 0);
                if (LLVMIsAConstant(cond) != null) {
                    if (LLVMConstIntGetZExtValue(cond) == 1) {
                        LLVMPositionBuilderAtEnd(builder, bb);
                        LLVMBuildBr(builder, trueBlock);
                        LLVMInstructionEraseFromParent(inst);
                    } else {
                        LLVMPositionBuilderAtEnd(builder, bb);
                        LLVMBuildBr(builder, falseBlock);
                        LLVMInstructionEraseFromParent(inst);
                    }
                }
            }
        }
    }

    private void travel(LLVMBasicBlockRef bb) {
        LLVMValueRef lastInst = LLVMGetBasicBlockTerminator(bb);
        if (LLVMIsABranchInst(lastInst) != null) {
            for (int num = 0; num < LLVMGetNumSuccessors(lastInst); num++) {
                if (!reachable.contains(LLVMGetSuccessor(lastInst, num))) {
                    reachable.add(LLVMGetSuccessor(lastInst, num));
                    travel(LLVMGetSuccessor(lastInst, num));
                }
            }
        }
    }

    private void buildCFG(LLVMValueRef func) {
        reachable.clear();
        LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func);
        travel(bb);
    }

    private void flowRecord(LLVMValueRef func) {
        predecessors.clear();
        successors.clear();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            predecessors.put(bb, new ArrayList<>());
            successors.put(bb, new ArrayList<>());
        }
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef inst = LLVMGetBasicBlockTerminator(bb);
            if (inst != null) {
                if (LLVMIsABranchInst(inst) != null) {
                    for (int num = 0; num < LLVMGetNumSuccessors(inst); num++) {
                        LLVMBasicBlockRef succ = LLVMGetSuccessor(inst, num);

                        // System.out.println(predecessors.get(succ));
                        // System.out.println(LLVMGetBasicBlockName(succ).getString());

                        predecessors.get(succ).add(bb);
                        successors.get(bb).add(succ);
                    }
                }
            }
        }
    }

    private void removeDeadBlock(LLVMValueRef func) {
        LLVMBasicBlockRef entry = LLVMGetEntryBasicBlock(func);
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

        List<LLVMBasicBlockRef> unreachableBlocks = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            if (!reachableBlocks.contains(bb)) {
                unreachableBlocks.add(bb);
            }
        }

        for (LLVMBasicBlockRef bb : unreachableBlocks) {
            LLVMDeleteBasicBlock(bb);
        }
    }

    private void mergeBlocks(LLVMValueRef func) {
        flowRecord(func);
        boolean merged = false;
        for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(func); block != null; block = LLVMGetNextBasicBlock(
                block)) {
            if (successors.get(block).size() == 1) {
                LLVMBasicBlockRef succ = successors.get(block).get(0);
                if (predecessors.get(succ).size() == 1 && predecessors.get(succ).get(0).equals(block)) {
                    LLVMValueRef lastInst = LLVMGetBasicBlockTerminator(block);
                    connectInst.add(lastInst);
                    merge(block, succ);
                    LLVMRemoveBasicBlockFromParent(succ);
                    merged = true;
                    break;
                }
            }
        }
        for (LLVMValueRef inst : connectInst) {
            LLVMInstructionEraseFromParent(inst);
        }
        connectInst.clear();
        if (merged) {
            mergeBlocks(func);
        }
    }

    private void merge(LLVMBasicBlockRef rootBlock, LLVMBasicBlockRef targetBlock) {
        instToMove.clear();
        for (LLVMValueRef inst = LLVMGetFirstInstruction(targetBlock); inst != null; inst = LLVMGetNextInstruction(
                inst)) {
            instToMove.add(inst);
        }
        LLVMPositionBuilderAtEnd(builder, rootBlock);
        for (LLVMValueRef inst : instToMove) {
            LLVMInstructionRemoveFromParent(inst);
            LLVMInsertIntoBuilder(builder, inst);
        }
    }

}