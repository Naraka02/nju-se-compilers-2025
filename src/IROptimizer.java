import IROptimizeModules.ConstProp;
import IROptimizeModules.DeadCode;
import IROptimizeModules.UnusedVar;
import IROptimizeModules.WhileLoopPass;
import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.llvm4j.llvm4j.Module;

import static org.bytedeco.llvm.global.LLVM.*;

public class IROptimizer {
    boolean optimized = false;

    public Module optimize(Module module) {
        ConstProp constProp = new ConstProp(module.getRef());
        UnusedVar unusedVar = new UnusedVar(module.getRef());
        DeadCode deadCode = new DeadCode(module.getRef());
        WhileLoopPass whileLoopPass = new WhileLoopPass(module.getRef());

        optimized = false;
        do {
            constProp.run();
            unusedVar.run();
            deadCode.run();
            //whileLoopPass.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized()
                    || whileLoopPass.isOptimized();
        } while (optimized);

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(LLVMGetFirstFunction(module.getRef())); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            System.out.println("Basic Block: " + LLVMGetBasicBlockName(bb).getString());
        }
        return module;
    }
}
