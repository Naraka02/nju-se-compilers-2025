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
        handleGlobalVars();

        ConstProp constProp = new ConstProp(mainFunc);
        UnusedVar unusedVar = new UnusedVar(mainFunc);
        DeadCode deadCode = new DeadCode(mainFunc);

        optimized = false;
        do {
            constProp.run();
            //constProp.checkInOut();
            unusedVar.run();
            deadCode.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized();
        } while (optimized);

        optimized = true;
        do {
            unusedVar.run();
            constProp.run();
            deadCode.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized();
        } while (optimized);

        optimized = true;
        do {
            deadCode.run();
            unusedVar.run();
            constProp.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized();
        } while (optimized);

        optimized = true;
        do {
            unusedVar.run();
            deadCode.run();
            constProp.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized();
        } while (optimized);

        optimized = true;
        do {
            constProp.run();
            deadCode.run();
            unusedVar.run();
            optimized = constProp.isOptimized() || unusedVar.isOptimized() || deadCode.isOptimized();
        } while (optimized);

        optimized = true;
        do {
            deadCode.run();
            constProp.run();
            unusedVar.run();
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
