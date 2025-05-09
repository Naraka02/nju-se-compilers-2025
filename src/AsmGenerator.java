import org.bytedeco.llvm.LLVM.*;
import org.llvm4j.llvm4j.*;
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

    public void op2(String op, String dest, String lhs, String rhs) {
        buffer.append(String.format("  %s %s, %s, %s\n", op, dest, lhs, rhs));
    }

    public void visitModule(Module module) {
        for (LLVMValueRef value = LLVMGetFirstGlobal(module.getRef()); value != null; value = LLVMGetNextGlobal(value)) {
            buffer.append("\t.data\n");
            buffer.append(String.format("%s:\n", LLVMGetValueName(value)));
            buffer.append(String.format("\t.word %d\n", LLVMConstIntGetZExtValue(value)));
            buffer.append("\n");
        }

        buffer.append("\t.text\n");
        for (LLVMValueRef func = LLVMGetFirstFunction(module.getRef()); func != null; func = LLVMGetNextFunction(func)) {
            visitFunc(func);
        }
    }

    public void visitFunc(LLVMValueRef func) {
        RegisterAllocator registerAllocator = new RegisterAllocator();

        String funcName = LLVMGetValueName(func).getString();
        buffer.append(String.format("\t.globl %s\n", funcName));
        buffer.append(String.format("%s:\n", funcName));

        registerAllocator.scanLifetime(func);
        int stackSize = registerAllocator.allocate();
        buffer.append(String.format("\taddi sp, sp, -%d\n", stackSize));

        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            visitBB(bb);
        }

        buffer.append("\taddi sp, sp, 0\n");
        buffer.append("\tli a7, 93\n");
        buffer.append("\tecall\n");
    }

    public void visitBB(LLVMBasicBlockRef bb) {
        buffer.append(String.format("%s:\n", LLVMGetBasicBlockName(bb).getString()));
        for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
            int opcode = LLVMGetInstructionOpcode(inst);
            int operandNum = LLVMGetNumOperands(inst);
            LLVMValueRef op1 = LLVMGetOperand(inst, 0);
            LLVMValueRef op2 = operandNum > 1 ? LLVMGetOperand(inst, 1) : null;

            switch (opcode) {
                case LLVMRet:
                    buffer.append(String.format("\tli a0, %d\n", LLVMConstIntGetZExtValue(op1)));
                    break;
                default:
                    buffer.append(String.format("\t; Unknown opcode %d, operand %d\n", opcode, operandNum));
            }
        }
    }
}