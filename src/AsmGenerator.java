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

    public void visitModule(Module module) {
        for (LLVMValueRef value = LLVMGetFirstGlobal(module.getRef()); value != null; value = LLVMGetNextGlobal(value)) {
            emit("\t.data\n");
            emit(String.format("%s:\n", LLVMGetValueName(value)));
            emit(String.format("\t.word %d\n", LLVMConstIntGetZExtValue(value)));
            emit("\n");
        }

        emit("\t.text\n");
        for (LLVMValueRef func = LLVMGetFirstFunction(module.getRef()); func != null; func = LLVMGetNextFunction(func)) {
            visitFunc(func);
        }
    }

    public void visitFunc(LLVMValueRef func) {
        RegisterAllocator registerAllocator = new RegisterAllocator();

        String funcName = LLVMGetValueName(func).getString();

        emit(String.format("\t.globl %s\n", funcName));
        emit(String.format("%s:\n", funcName));

        registerAllocator.scanLifetime(func);
        int stackSize = registerAllocator.allocate();
        emit(String.format("\taddi sp, sp, %d\n", stackSize > 0 ? -stackSize : stackSize));

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            emit(String.format("%s:\n", LLVMGetBasicBlockName(bb).getString()));
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                int operandNum = LLVMGetNumOperands(inst);
                LLVMValueRef op1, op2;
                op1 = operandNum > 0 ? LLVMGetOperand(inst, 0) : null;
                op2 = operandNum > 1 ? LLVMGetOperand(inst, 1) : null;
                String op1Name = op1 != null ? LLVMGetValueName(op1).getString() : null;
                String op2Name = op2 != null ? LLVMGetValueName(op2).getString() : null;
                String destName = LLVMGetValueName(inst).getString();
                String op1Reg = registerAllocator.getRegister(op1Name);
                String op2Reg = registerAllocator.getRegister(op2Name);
                String destReg = registerAllocator.getRegister(destName);

                switch (opcode) {
                    case LLVMRet:
                        emit(String.format("\tli a0, %s\n", op1Reg));
                        break;
                    case LLVMAdd:
                        op2("add", destReg, op1Reg, op2Reg);
                        break;
                    default:
                        emit(String.format("\t; Unknown opcode %d, operand %d\n", opcode, operandNum));
                }
            }
        }

        emit("\taddi sp, sp, 0\n");
        emit("\tli a7, 93\n");
        emit("\tecall\n");
    }

}