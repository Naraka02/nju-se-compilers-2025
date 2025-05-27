import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.llvm4j.llvm4j.Module;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.bytedeco.llvm.global.LLVM.*;

public class IROptimizer {
    private final Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> predecessors = new HashMap<>();
    private final Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> successors = new HashMap<>();

    public Module optimize(Module module) {
        for (LLVMValueRef func = LLVMGetFirstFunction(module.getRef()); func != null; func = LLVMGetNextFunction(func)) {
            constProp(func);
        }
        return module;
    }

    private void constProp(LLVMValueRef func) {
        buildCFG(func);
    }

    private void buildCFG(LLVMValueRef func) {
        for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(func); block != null; block = LLVMGetNextBasicBlock(block)) {
            List<LLVMBasicBlockRef> preds = new ArrayList<>();
            List<LLVMBasicBlockRef> succs = new ArrayList<>();

            LLVMValueRef terminator = LLVMGetLastInstruction(block);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succBB = LLVMGetSuccessor(terminator, i);
                    succs.add(succBB);
                    predecessors.computeIfAbsent(succBB, k -> new ArrayList<>()).add(block);
                }
            }
            successors.put(block, succs);
        }

        for (LLVMBasicBlockRef block = LLVMGetFirstBasicBlock(func); block != null; block = LLVMGetNextBasicBlock(block)) {
            System.out.println("Basic Block: " + LLVMGetValueName(LLVMBasicBlockAsValue(block)).getString());
            List<LLVMBasicBlockRef> preds = predecessors.get(block);
            if (preds != null) {
                System.out.print("  Predecessors: ");
                for (LLVMBasicBlockRef pred : preds) {
                    System.out.print(LLVMGetValueName(LLVMBasicBlockAsValue(pred)).getString() + " ");
                }
                System.out.println();
            } else {
                System.out.println("  No predecessors");
            }
            List<LLVMBasicBlockRef> succs = successors.get(block);

            if (succs != null) {
                System.out.print("  Successors: ");
                for (LLVMBasicBlockRef succ : succs) {
                    System.out.print(LLVMGetValueName(LLVMBasicBlockAsValue(succ)).getString() + " ");
                }
                System.out.println();
            } else {
                System.out.println("  No successors");
            }
        }
    }
}
