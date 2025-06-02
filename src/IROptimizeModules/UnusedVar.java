package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import static org.bytedeco.llvm.global.LLVM.*;

public class UnusedVar {
    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef moduleRef;
    private final Set<LLVMValueRef> allVars = new HashSet<>();
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public UnusedVar(LLVMModuleRef moduleRef) {
        this.moduleRef = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
    }

    public void run() {
        optimized = false;
        initialize();
        collectAllVars();
        removeUnusedVars();
    }

    private void initialize() {
        allVars.clear();
    }

    private void removeUnusedVars() {
        List<LLVMValueRef> toRemove = new ArrayList<>();

        for (LLVMValueRef var : allVars) {
            if (getVarUseCount(var) > 0) {
                continue;
            }
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    int opcode = LLVMGetInstructionOpcode(inst);
                    if (opcode == LLVMStore) {
                        LLVMValueRef operand = LLVMGetOperand(inst, 1);
                        if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(operand).getString())) {
                            toRemove.add(inst);
                        }
                    } else if (!LLVMGetValueName(inst).getString().isEmpty()) {
                        if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                            toRemove.add(inst);
                        }
                    }
                }
            }
        }
        for (LLVMValueRef inst : toRemove) {
            LLVMInstructionRemoveFromParent(inst);
        }
        if (!toRemove.isEmpty()) {
            optimized = true;
        }
    }

    private void collectAllVars() {
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int numOperands = LLVMGetNumOperands(inst);
                int opcode = LLVMGetInstructionOpcode(inst);
                if (opcode == LLVMBr) {
                    if (numOperands == 3) {
                        LLVMValueRef operand = LLVMGetOperand(inst, 0);
                        if (LLVMIsAConstant(operand) == null) {
                            allVars.add(operand);
                        }
                    }
                    continue;
                }
                if (!LLVMGetValueName(inst).getString().isEmpty()) {
                    allVars.add(inst);
                }
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    if (LLVMIsAConstant(operand) == null) {
                        allVars.add(operand);
                    }
                }
            }
        }
    }

    private int getVarUseCount(LLVMValueRef var) {
        int count = 0;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                LLVMValueRef op1 = LLVMGetOperand(inst, 0);
                LLVMValueRef op2 = LLVMGetOperand(inst, 1);
                String instName = LLVMGetValueName(inst).getString();
                String op1Name = LLVMGetValueName(op1).getString();
                String op2Name = LLVMGetValueName(op2).getString();
                String varName = LLVMGetValueName(var).getString();
                switch (opcode) {
                    case LLVMLoad:
                    case LLVMBr:
                        if (op1Name.equals(varName)) {
                            count++;
                        }
                        break;
                    case LLVMAdd:
                    case LLVMSub:
                    case LLVMMul:
                    case LLVMSDiv:
                    case LLVMSRem:
                    case LLVMXor:
                    case LLVMICmp:
                        if (op1Name.equals(varName) || op2Name.equals(varName)) {
                            count++;
                        }
                        break;
                    case LLVMStore:
                    case LLVMZExt:
                    case LLVMSExt:
                    case LLVMAlloca:
                    case LLVMRet:
                        break;
                    default:
                        System.out.println("Unhandled instruction: " + LLVMGetValueName(inst).getString());
                }
            }
        }
        return count;
    }
}
