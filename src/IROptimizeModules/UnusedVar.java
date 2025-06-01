package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.bytedeco.llvm.global.LLVM.*;

public class UnusedVar {
    private final LLVMValueRef mainFunc;
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public UnusedVar(LLVMValueRef mainFunc) {
        this.mainFunc = mainFunc;
    }

    public void run() {
        optimized = false;
        boolean localOpt;
        do {
            localOpt = false;
            Map<LLVMValueRef, Integer> useCount = new HashMap<>();
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    useCount.put(inst, 0);
                }
            }
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    int numOp = LLVMGetNumOperands(inst);
                    for (int i = 0; i < numOp; i++) {
                        LLVMValueRef op = LLVMGetOperand(inst, i);
                        if (useCount.containsKey(op)) {
                            useCount.put(op, useCount.get(op) + 1);
                        }
                    }
                }
            }
            List<LLVMValueRef> toRemove = new ArrayList<>();
            for (Map.Entry<LLVMValueRef, Integer> e : useCount.entrySet()) {
                if (e.getValue() != 0) continue;
                LLVMValueRef inst = e.getKey();
                int opc = LLVMGetInstructionOpcode(inst);
                if (opc == LLVMStore || opc == LLVMCall || opc == LLVMRet || opc == LLVMBr) continue;
                toRemove.add(inst);
            }
            for (LLVMValueRef inst : toRemove) {
                LLVMInstructionEraseFromParent(inst);
                localOpt = true;
            }

            // after side-effect-free inst removal, eliminate unused memory vars
            // collect alloca ptrs
            List<LLVMValueRef> allocas = new ArrayList<>();
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
                 bb != null;
                 bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb);
                     inst != null;
                     inst = LLVMGetNextInstruction(inst)) {
                    if (LLVMGetInstructionOpcode(inst) == LLVMAlloca) {
                        allocas.add(inst);
                    }
                }
            }
            // count loads per alloca
            Map<LLVMValueRef, Integer> loadCount = new HashMap<>();
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
                 bb != null;
                 bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb);
                     inst != null;
                     inst = LLVMGetNextInstruction(inst)) {
                    if (LLVMGetInstructionOpcode(inst) == LLVMLoad) {
                        LLVMValueRef ptr = LLVMGetOperand(inst, 0);
                        loadCount.put(ptr, loadCount.getOrDefault(ptr, 0) + 1);
                    }
                }
            }
            // remove stores and allocas with zero loads
            for (LLVMValueRef allocaInst : allocas) {
                if (loadCount.getOrDefault(allocaInst, 0) == 0) {
                    // remove stores to this alloca
                    for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
                         bb != null;
                         bb = LLVMGetNextBasicBlock(bb)) {
                        for (LLVMValueRef inst = LLVMGetFirstInstruction(bb);
                             inst != null;
                             inst = LLVMGetNextInstruction(inst)) {
                            if (LLVMGetInstructionOpcode(inst) == LLVMStore && LLVMGetOperand(inst, 1).equals(allocaInst)) {
                                LLVMInstructionEraseFromParent(inst);
                                localOpt = true;
                            }
                        }
                    }
                    // remove the alloca itself
                    LLVMInstructionEraseFromParent(allocaInst);
                    localOpt = true;
                }
            }

            if (localOpt) optimized = true;
        } while (localOpt);
    }
}
