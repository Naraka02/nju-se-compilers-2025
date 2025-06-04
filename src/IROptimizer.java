import IROptimizeModules.ConstPropPass;
import IROptimizeModules.DeadCodePass;
import IROptimizeModules.UnusedVarPass;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.llvm4j.llvm4j.Module;

public class IROptimizer {
    boolean optimized = false;

    public void optimize(Module module) {
        ConstPropPass constPropPass = new ConstPropPass(module.getRef());
        UnusedVarPass unusedVarPass = new UnusedVarPass(module.getRef());
        DeadCodePass deadCodePass = new DeadCodePass();

        optimized = false;
        do {
            constPropPass.run();
            unusedVarPass.run();
            LLVMModuleRef optimizedModule = new LLVMModuleRef(module.getRef());
            deadCodePass.run(optimizedModule);

            optimized = constPropPass.isOptimized() || unusedVarPass.isOptimized() || !optimizedModule.equals(module.getRef());
        } while (optimized);

    }
}
