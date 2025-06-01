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

    private final Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = new HashMap<>();
    private final Set<LLVMBasicBlockRef> loopHeaders = new HashSet<>();

    public boolean isOptimized() {
        return optimized;
    }

    public WhileLoopPass(LLVMModuleRef moduleRef) {
        this.moduleRef = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
    }

    public void run() {
        initialize();
        buildCFG();
        getLoopHeaders();
        for (LLVMBasicBlockRef bb: loopHeaders) {
            System.out.println(LLVMGetBasicBlockName(bb).getString());
        }
    }

    private void initialize() {
        optimized = false;
    }

    private void getLoopHeaders() {
        loopHeaders.clear();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();
        Set<LLVMBasicBlockRef> visited = new HashSet<>();
        queue.add(LLVMGetEntryBasicBlock(mainFunc));

        while (!queue.isEmpty()) {
            LLVMBasicBlockRef current = queue.poll();
            visited.add(current);
            System.out.println("Processing: " + LLVMGetBasicBlockName(current).getString());

            List<LLVMBasicBlockRef> successors = cfg.get(current);
            if (successors != null) {
                for (LLVMBasicBlockRef succ : successors) {
                    if (visited.contains(succ)) {
                        loopHeaders.add(current);
                    } else {
                        queue.add(succ);
                    }
                }
            }
        }
    }

    private void buildCFG() {
        cfg.clear();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            List<LLVMBasicBlockRef> successors = new ArrayList<>();
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);
            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    successors.add(succ);
                }
            }
            cfg.put(bb, successors);
        }
    }
}
