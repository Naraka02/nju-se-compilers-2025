import org.bytedeco.llvm.LLVM.*;
import org.llvm4j.llvm4j.Module;
import static org.bytedeco.llvm.global.LLVM.*;

import java.io.File;
import java.io.FileWriter;

public class AsmGenerator {
    private final StringBuffer buffer = new StringBuffer();

    public void generateAsm(File outputFile) {
        try {
            FileWriter writer = new FileWriter(outputFile);
            writer.write(buffer.toString());
            writer.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void emit(String str) {
        buffer.append(str);
    }

    public void op2(String op, String dest, String lhs, String rhs) {
        emit(String.format("  %s %s, %s, %s\n", op, dest, lhs, rhs));
    }

    public void op1(String op, String dest, String src) {
        emit(String.format("  %s %s, %s\n", op, dest, src));
    }

    public void opStore(LLVMValueRef dest, LLVMValueRef src) {
        String destReg = LLVMGetValueName(dest).getString();
        String srcReg = LLVMGetValueName(src).getString();
        emit(String.format("  sw %s, %s\n", srcReg, destReg));
    }

    public void visitModule(Module module) {
        for (LLVMValueRef value = LLVMGetFirstGlobal(module.getRef()); value != null; value = LLVMGetNextGlobal(value)) {
            emit("  .data\n");
            emit(String.format("%s:\n", LLVMGetValueName(value).getString()));
            emit(String.format("  .word %s\n", LLVMConstIntGetZExtValue(LLVMGetInitializer(value))));
            emit("\n");
        }

        emit("  .text\n");
        for (LLVMValueRef func = LLVMGetFirstFunction(module.getRef()); func != null; func = LLVMGetNextFunction(func)) {
            visitFunc(func);
        }
    }

    public void visitFunc(LLVMValueRef func) {
        RegisterAllocator registerAllocator = new RegisterAllocator();

        String funcName = LLVMGetValueName(func).getString();

        emit(String.format("  .globl %s\n", funcName));
        emit(String.format("%s:\n", funcName));

        registerAllocator.scanLifetime(func);
        int stackSize = registerAllocator.allocate();
        emit(String.format("  addi sp, sp, %d\n", stackSize > 0 ? -stackSize : stackSize));

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            emit(String.format("%s:\n", LLVMGetBasicBlockName(bb).getString()));
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                int operandNum = LLVMGetNumOperands(inst);
                LLVMValueRef op1, op2;
                op1 = operandNum > 0 ? LLVMGetOperand(inst, 0) : null;
                op2 = operandNum > 1 ? LLVMGetOperand(inst, 1) : null;
                String op1Str = getString(registerAllocator, op1);
                String op2Str = getString(registerAllocator, op2);
                String destReg = getString(registerAllocator, inst);

                switch (opcode) {
                    case LLVMRet:
                        if (operandNum > 0) {
                            emit(String.format("  li a0, %s\n", op1Str));
                        }
                        break;
                    case LLVMAdd:
                        op2("add", destReg, op1Str, op2Str);
                        break;
                    case LLVMSub:
                        op2("sub", destReg, op1Str, op2Str);
                        break;
                    case LLVMMul:
                        op2("mul", destReg, op1Str, op2Str);
                        break;
                    case LLVMUDiv:
                        op2("div", destReg, op1Str, op2Str);
                        break;
                    case LLVMStore:
                        opStore(op1, op2);
                    default:
                        emit(String.format("  ; Unknown opcode %d, operand %d\n", opcode, operandNum));
                }
            }
        }

        emit("  addi sp, sp, 0\n");
        emit("  li a7, 93\n");
        emit("  ecall\n");
    }

    private String getString(RegisterAllocator registerAllocator, LLVMValueRef op1) {
        String op1Str;
        if (op1 != null) {
            if (LLVMIsAGlobalVariable(op1) != null) {
                op1Str = LLVMConstIntGetZExtValue(LLVMGetInitializer(op1)) + "";
            } else if(LLVMIsAConstantInt(op1) != null) {
                op1Str = LLVMConstIntGetZExtValue(op1) + "";
            } else {
                op1Str = registerAllocator.getRegister(LLVMGetValueName(op1).getString());
            }
        } else {
            op1Str = null;
        }
        return op1Str;
    }

}