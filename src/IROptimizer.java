import IROptimizeModules.ConstPropPass;
import IROptimizeModules.DeadCodePass;
import IROptimizeModules.UnusedVarPass;
import IROptimizeModules.WhileLoopPass;
import org.llvm4j.llvm4j.Module;

public class IROptimizer {
    boolean optimized = false;

    public Module optimize(Module module) {
        ConstPropPass constPropPass = new ConstPropPass(module.getRef());
        UnusedVarPass unusedVarPass = new UnusedVarPass(module.getRef());
        DeadCodePass deadCodePass = new DeadCodePass(module.getRef());
        WhileLoopPass whileLoopPass = new WhileLoopPass(module.getRef());

        optimized = false;
        do {
            constPropPass.run();
            unusedVarPass.run();
            System.out.println("Const Prop: " + constPropPass.isOptimized());
            deadCodePass.run();
            //whileLoopPass.run();

            optimized = constPropPass.isOptimized() || unusedVarPass.isOptimized() || deadCodePass.isOptimized()
                    || whileLoopPass.isOptimized();
        } while (optimized);

        return module;
    }
}
