package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import static org.bytedeco.llvm.global.LLVM.*;

public class UnusedVar {
    private final LLVMValueRef mainFunc;
    private final Set<LLVMValueRef> allVars = new HashSet<>();
    private boolean optimized = false;

    public boolean isOptimized() {
        return optimized;
    }

    public UnusedVar(LLVMValueRef mainFunc) {
        this.mainFunc = mainFunc;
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
//            System.out.println(LLVMGetValueName(var).getString());
//            System.out.println(getVarUseCount(var));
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
                    } else if (opcode == LLVMAlloca) {
                        if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                            toRemove.add(inst);
                        }
                    } else if (opcode == LLVMMul || opcode == LLVMLoad) {
                        if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(inst).getString())) {
                            toRemove.add(inst);
                        }
                    }
                }
            }
        }
        for (LLVMValueRef inst : toRemove) {
            LLVMInstructionEraseFromParent(inst);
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
                if (opcode == LLVMAlloca) {
                    continue;
                }
                if (opcode == LLVMStore) {
                    LLVMValueRef operand = LLVMGetOperand(inst, 0);
                    System.out.println(LLVMGetValueName(operand).getString());
                    if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(operand).getString())) {
                        count++;
                    }
                    continue;
                }
                int numOperands = LLVMGetNumOperands(inst);
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    if (LLVMGetValueName(var).getString().equals(LLVMGetValueName(operand).getString())) {
                        count++;
                    }
                }
            }
        }
        return count;
    }
}
