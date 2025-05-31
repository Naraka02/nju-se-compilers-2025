import IROptimizeModules.ConstProp;
import IROptimizeModules.DeadCode;
import IROptimizeModules.UnusedVar;
import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.llvm4j.llvm4j.Module;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class IROptimizer {
    private final Set<LLVMValueRef> globalVars = new HashSet<>();
    private LLVMValueRef mainFunc;
    boolean optimized = false;

    public Module optimize(Module module) {
        for (LLVMValueRef value = LLVMGetFirstGlobal(module.getRef()); value != null; value = LLVMGetNextGlobal(value)) {
            globalVars.add(value);
        }

        mainFunc = LLVMGetNamedFunction(module.getRef(), "main");

        ConstProp constProp = new ConstProp(mainFunc, globalVars);
        UnusedVar unusedVar = new UnusedVar(mainFunc);
        DeadCode deadCode = new DeadCode(mainFunc);

        do {
            //constProp.run();
            //constProp.checkInOut();
            unusedVar.run();
            deadCode.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized();
        } while (optimized);
        return module;
    }

}
