import IROptimizeModules.ConstProp;
import IROptimizeModules.DeadCode;
import IROptimizeModules.UnusedVar;
import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.llvm4j.llvm4j.Module;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class IROptimizer {
    boolean optimized = false;

    public Module optimize(Module module) {
        LLVMValueRef mainFunc = LLVMGetNamedFunction(module.getRef(), "main");

        ConstProp constProp = new ConstProp(module.getRef());
        UnusedVar unusedVar = new UnusedVar(module.getRef());
        DeadCode deadCode = new DeadCode(module.getRef());

        optimized = false;
        do {
            constProp.run();
            unusedVar.run();
            deadCode.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized();
        } while (optimized);
        return module;
    }
}
