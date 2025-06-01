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
    private final Map<LLVMBasicBlockRef, Integer> loopTimeCount = new HashMap<>();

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
        List<LLVMBasicBlockRef> visited = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
             bb != null;
             bb = LLVMGetNextBasicBlock(bb)) {
            visited.add(bb);
            LLVMValueRef term = LLVMGetBasicBlockTerminator(bb);
            if (LLVMIsConditional(term) != 0 && LLVMGetInstructionOpcode(term) == LLVMBr) {
                for (int i = 0; i < 2; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(term, i);
                    if (visited.contains(succ)) {
                        if (loopEntries.add(succ)) {
                            loopTimeCount.put(succ, 0);
                        }
                    }
                }
            }
        }
    }

    // Public getters for loop entries and their iteration counts
    public Set<LLVMBasicBlockRef> getLoopEntriesSet() {
        return Collections.unmodifiableSet(loopEntries);
    }

    public Map<LLVMBasicBlockRef, Integer> getLoopTimeCount() {
        return Collections.unmodifiableMap(loopTimeCount);
    }
}
