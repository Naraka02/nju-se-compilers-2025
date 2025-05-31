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

    public Module optimize(Module module) {
        for (LLVMValueRef value = LLVMGetFirstGlobal(module.getRef()); value != null; value = LLVMGetNextGlobal(value)) {
            globalVars.add(value);
        }

        mainFunc = LLVMGetNamedFunction(module.getRef(), "main");
        handleGlobalVars();

        ConstProp constProp = new ConstProp(mainFunc);
        constProp.run();
        //constProp.checkInOut();

        UnusedVar unusedVar = new UnusedVar(mainFunc);
        unusedVar.run();

        DeadCode deadCode = new DeadCode(mainFunc);
        deadCode.run();

        ConstProp constProp2 = new ConstProp(mainFunc);
        constProp2.run();
        return module;
    }




    private void handleGlobalVars() {
        for (LLVMValueRef var : globalVars) {
            int count = 0;
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                        count++;
                    }
                }
            }
            if (count == 0) {
                LLVMValueRef constInst = LLVMConstInt(LLVMTypeOf(var), LLVMConstIntGetZExtValue(LLVMGetInitializer(var)), 0);
                LLVMReplaceAllUsesWith(var, constInst);
            }
        }
    }
}
