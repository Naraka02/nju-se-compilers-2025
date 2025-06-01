package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import static org.bytedeco.llvm.global.LLVM.*;

public class InstCombine {
    private final LLVMValueRef mainFunc;
    private boolean optimized = false;

    public InstCombine(LLVMValueRef mainFunc) {
        this.mainFunc = mainFunc;
    }

    public boolean isOptimized() {
        return optimized;
    }

    public void run() {
        optimized = false;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
             bb != null;
             bb = LLVMGetNextBasicBlock(bb)) {
            LLVMValueRef inst = LLVMGetFirstInstruction(bb);
            while (inst != null) {
                LLVMValueRef next = LLVMGetNextInstruction(inst);
                int opcode = LLVMGetInstructionOpcode(inst);
                LLVMValueRef op1, op2;
                long c1, c2;
                LLVMValueRef newVal = null;
                switch (opcode) {
                    case LLVMAdd:
                        op1 = LLVMGetOperand(inst, 0);
                        op2 = LLVMGetOperand(inst, 1);
                        if (LLVMIsAConstantInt(op1) != null && (c1 = LLVMConstIntGetZExtValue(op1)) == 0) newVal = op2;
                        else if (LLVMIsAConstantInt(op2) != null && (c2 = LLVMConstIntGetZExtValue(op2)) == 0) newVal = op1;
                        break;
                    case LLVMSub:
                        op1 = LLVMGetOperand(inst, 0);
                        op2 = LLVMGetOperand(inst, 1);
                        if (LLVMIsAConstantInt(op2) != null && (c2 = LLVMConstIntGetZExtValue(op2)) == 0) newVal = op1;
                        else if (op1.equals(op2)) newVal = LLVMConstInt(LLVMTypeOf(inst), 0, 0);
                        break;
                    case LLVMMul:
                        op1 = LLVMGetOperand(inst, 0);
                        op2 = LLVMGetOperand(inst, 1);
                        if (LLVMIsAConstantInt(op1) != null && (c1 = LLVMConstIntGetZExtValue(op1)) == 1) newVal = op2;
                        else if (LLVMIsAConstantInt(op2) != null && (c2 = LLVMConstIntGetZExtValue(op2)) == 1) newVal = op1;
                        else if ((LLVMIsAConstantInt(op1) != null && (c1 = LLVMConstIntGetZExtValue(op1)) == 0)
                              || (LLVMIsAConstantInt(op2) != null && (c2 = LLVMConstIntGetZExtValue(op2)) == 0))
                            newVal = LLVMConstInt(LLVMTypeOf(inst), 0, 0);
                        break;
                    case LLVMSDiv:
                        op1 = LLVMGetOperand(inst, 0);
                        op2 = LLVMGetOperand(inst, 1);
                        if (LLVMIsAConstantInt(op2) != null && (c2 = LLVMConstIntGetZExtValue(op2)) == 1) newVal = op1;
                        break;
                    case LLVMXor:
                        op1 = LLVMGetOperand(inst, 0);
                        op2 = LLVMGetOperand(inst, 1);
                        if (LLVMIsAConstantInt(op2) != null && (c2 = LLVMConstIntGetZExtValue(op2)) == 0) newVal = op1;
                        else if (LLVMIsAConstantInt(op1) != null && (c1 = LLVMConstIntGetZExtValue(op1)) == 0) newVal = op2;
                        else if (op1.equals(op2)) newVal = LLVMConstInt(LLVMTypeOf(inst), 0, 0);
                        break;
                    default:
                        break;
                }
                if (newVal != null) {
                    LLVMReplaceAllUsesWith(inst, newVal);
                    LLVMInstructionEraseFromParent(inst);
                    optimized = true;
                }
                inst = next;
            }
        }
    }
}
