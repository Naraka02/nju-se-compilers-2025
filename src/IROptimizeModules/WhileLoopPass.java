package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.llvm4j.llvm4j.Module;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class WhileLoopPass {
    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef moduleRef;
    private boolean optimized = false;

    private final Set<LLVMBasicBlockRef> loopEntries = new HashSet<>();
    private final Map<LLVMBasicBlockRef, Integer> loopTimes = new HashMap<>();

    public boolean isOptimized() {
        return optimized;
    }

    public WhileLoopPass(LLVMModuleRef moduleRef) {
        this.moduleRef = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
    }

    public void run() {
        initialize();
        getLoopEntries();
        for (LLVMBasicBlockRef entry : loopEntries) {
            System.out.println("Loop entry: " + LLVMGetBasicBlockName(entry).getString());
        }
    }

    private void initialize() {
        loopEntries.clear();
        optimized = false;
    }

    private void getLoopEntries() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator == null) continue;

            int numSuccessors = LLVMGetNumSuccessors(terminator);
            if (numSuccessors > 1) {
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef successor = LLVMGetSuccessor(terminator, i);
                    if (successor != null && !loopEntries.contains(successor)) {
                        loopEntries.add(successor);
                    }
                }
            }
        }
    }


}
