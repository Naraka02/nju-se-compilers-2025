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
        mainFunc = LLVMGetNamedFunction(module.getRef(), "main");
        for (LLVMValueRef value = LLVMGetFirstGlobal(module.getRef()); value != null; value = LLVMGetNextGlobal(value)) {
            globalVars.add(value);
        }

        handleGlobalVars();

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

    private void handleGlobalVars() {
        for (LLVMValueRef var : globalVars) {
            int count = 0;
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                        count++;
                    } else if (LLVMGetInstructionOpcode(inst) == LLVMStore &&
                            LLVMGetValueName(var).getString().equals(LLVMGetValueName(LLVMGetOperand(inst, 1)).getString())) {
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
