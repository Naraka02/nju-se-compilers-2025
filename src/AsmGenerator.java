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

    private String prepareOperand(String operand, String tempReg) {
        if (isRegister(operand)) {
            return operand;
        } else if (isOnStack(operand)) {
            emit(String.format("  lw %s, %s\n", tempReg, operand));
            return tempReg;
        } else if (isInteger(operand)) {
            emit(String.format("  li %s, %s\n", tempReg, operand));
            return tempReg;
        } else {
            emit(String.format("  la %s, %s\n", "t2", operand));
            emit(String.format("  lw %s, 0(t2)\n", tempReg));
            return tempReg;
        }
    }

    private boolean isInteger(String str) {
        try {
            Integer.parseInt(str);
            return true;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    private boolean isRegister(String str) {
        String[] registerPool = RegisterAllocator.getRegisterPool();
        for (String register : registerPool) {
            if (str.equals(register)) {
                return true;
            }
        }
        return false;
    }

    private boolean isOnStack(String str) {
        return str.endsWith("(sp)");
    }

    public void opStore(String src, String dest) {
        if (isRegister(dest)) {
            if (isRegister(src)) {
                emit(String.format("  mv %s, %s\n", dest, src));
            } else if (isOnStack(src)) {
                emit(String.format("  lw %s, %s\n", dest, src));
            } else if (isInteger(src)) {
                emit(String.format("  li %s, %s\n", dest, src));
            } else {
                emit(String.format("  la %s, %s\n", "t2", src));
                emit(String.format("  lw %s, 0(t2)\n", dest));
            }
        } else if (isOnStack(dest)) {
            if (isRegister(src)) {
                emit(String.format("  sw %s, %s\n", src, dest));
            } else if (isOnStack(src)) {
                emit(String.format("  lw %s, %s\n", "t0", src));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            } else if (isInteger(src)) {
                emit(String.format("  li %s, %s\n", "t0", src));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            } else {
                emit(String.format("  la %s, %s\n", "t2", src));
                emit(String.format("  lw %s, 0(t2)\n", "t0"));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            }
        } else {
            emit(String.format("  la t2, %s\n", dest));
            if (isRegister(src)) {
                emit(String.format("  sw %s, %s\n", src, dest));
            } else if (isOnStack(src)) {
                emit(String.format("  lw %s, %s\n", "t0", src));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            } else if (isInteger(src)) {
                emit(String.format("  li %s, %s\n", "t0", src));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            } else {
                emit(String.format("  la %s, %s\n", "t2", src));
                emit(String.format("  lw %s, 0(t2)\n", "t0"));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            }
        }
    }

    public void opLoad(String dest, String src) {
        if (isRegister(dest)) {
            if (isRegister(src)) {
                emit(String.format("  mv %s, %s\n", dest, src));
            } else if (isOnStack(src)) {
                emit(String.format("  lw %s, %s\n", dest, src));
            } else if (isInteger(src)) {
                emit(String.format("  li %s, %s\n", dest, src));
            } else {
                emit(String.format("  la %s, %s\n", "t2", src));
                emit(String.format("  lw %s, 0(t2)\n", dest));
            }
        } else if (isOnStack(dest)) {
            if (isRegister(src)) {
                emit(String.format("  sw %s, %s\n", src, dest));
            } else if (isOnStack(src)) {
                emit(String.format("  lw %s, %s\n", "t0", src));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            } else if (isInteger(src)) {
                emit(String.format("  li %s, %s\n", "t0", src));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            } else {
                emit(String.format("  la %s, %s\n", "t2", src));
                emit(String.format("  lw %s, 0(t2)\n", "t0"));
                emit(String.format("  sw %s, %s\n", "t0", dest));
            }
        } else {
            emit(String.format("  la t2, %s\n", dest));
            if (isRegister(src)) {
                emit(String.format("  sw %s, 0(t2)\n", src));
            } else if (isOnStack(src)) {
                emit(String.format("  lw %s, %s\n", "t0", src));
                emit(String.format("  sw %s, 0(t2)\n", "t0"));
            } else if (isInteger(src)) {
                emit(String.format("  li %s, %s\n", "t0", src));
                emit(String.format("  sw %s, 0(t2)\n", "t0"));
            } else {
                emit(String.format("  la %s, %s\n", "t1", src));
                emit(String.format("  lw %s, 0(t1)\n", "t0"));
                emit(String.format("  sw %s, 0(t2)\n", "t0"));
            }
        }
    }

    public void opBinary(int opcode, String dest, String src1, String src2) {
        String op;
        switch (opcode) {
            case LLVMAdd:
                op = "add";
                break;
            case LLVMMul:
                op = "mul";
                break;
            case LLVMSub:
                op = "sub";
                break;
            case LLVMUDiv:
                op = "divu";
                break;
            case LLVMSDiv:
                op = "div";
                break;
            case LLVMSRem:
                op = "rem";
                break;
            default:
                op = "unknown";
        }

        String reg1 = prepareOperand(src1, "t0");
        String reg2 = prepareOperand(src2, "t1");

        if (isOnStack(dest)) {
            emit(String.format("  %s %s, %s, %s\n", op, "t0", reg1, reg2));
            emit(String.format("  sw %s, %s\n", "t0", dest));
        } else {
            emit(String.format("  %s %s, %s, %s\n", op, dest, reg1, reg2));
        }
    }

    public void opIcmp(int predicate, String dest, String op1, String op2) {
        String reg1 = prepareOperand(op1, "t0");
        String reg2 = prepareOperand(op2, "t1");

        switch (predicate) {
            case LLVMIntEQ:
                emit(String.format("  sub %s, %s, %s\n", "t0", reg1, reg2));
                if (isOnStack(dest)) {
                    emit(String.format("  seqz %s, %s\n", "t0", "t0"));
                    emit(String.format("  sw %s, %s\n", "t0", dest));
                } else {
                    emit(String.format("  seqz %s, %s\n", dest, "t0"));
                }
                break;
            case LLVMIntNE:
                emit(String.format("  sub %s, %s, %s\n", "t0", reg1, reg2));
                if (isOnStack(dest)) {
                    emit(String.format("  snez %s, %s\n", "t0", "t0"));
                    emit(String.format("  sw %s, %s\n", "t0", dest));
                } else {
                    emit(String.format("  snez %s, %s\n", dest, "t0"));
                }
                break;
            case LLVMIntSGT:
                if (isOnStack(dest)) {
                    emit(String.format("  %s %s, %s, %s\n", "slt", "t0", reg2, reg1));
                    emit(String.format("  sw %s, %s\n", "t0", dest));
                } else {
                    emit(String.format("  %s %s, %s, %s\n", "slt", dest, reg2, reg1));
                }
                break;
            case LLVMIntSGE:
                if (isOnStack(dest)) {
                    emit(String.format("  %s %s, %s, %s\n", "slt", "t0", reg1, reg2));
                    emit(String.format("  seqz %s, %s\n", "t0", "t0"));
                    emit(String.format("  sw %s, %s\n", "t0", dest));
                } else {
                    emit(String.format("  %s %s, %s, %s\n", "slt", dest, reg1, reg2));
                    emit(String.format("  seqz %s, %s\n", dest, dest));
                }
                break;
            case LLVMIntSLT:
                if (isOnStack(dest)) {
                    emit(String.format("  %s %s, %s, %s\n", "slt", "t0", reg1, reg2));
                    emit(String.format("  sw %s, %s\n", "t0", dest));
                } else {
                    emit(String.format("  %s %s, %s, %s\n", "slt", dest, reg1, reg2));
                }
                break;
            case LLVMIntSLE:
                if (isOnStack(dest)) {
                    emit(String.format("  %s %s, %s, %s\n", "slt", "t0", reg2, reg1));
                    emit(String.format("  seqz %s, %s\n", "t0", "t0"));
                    emit(String.format("  sw %s, %s\n", "t0", dest));
                } else {
                    emit(String.format("  %s %s, %s, %s\n", "slt", dest, reg2, reg1));
                    emit(String.format("  seqz %s, %s\n", dest, dest));
                }
                break;
            default:
                throw new RuntimeException("Unknown predicate: " + predicate);
        }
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
                LLVMValueRef op1, op2, op3;
                op1 = operandNum > 0 ? LLVMGetOperand(inst, 0) : null;
                op2 = operandNum > 1 ? LLVMGetOperand(inst, 1) : null;
                op3 = operandNum > 2 ? LLVMGetOperand(inst, 2) : null;
                String op1Str = getString(registerAllocator, op1);
                String op2Str = getString(registerAllocator, op2);
                String op3Str = getString(registerAllocator, op3);
                String destReg = getString(registerAllocator, inst);

                switch (opcode) {
                    case LLVMRet:
                        if (operandNum > 0) {
                            if (isRegister(op1Str)) {
                                emit(String.format("  mv a0, %s\n", op1Str));
                            } else if(isInteger(op1Str)) {
                                emit(String.format("  li a0, %s\n", op1Str));
                            } else if(isOnStack(op1Str)) {
                                emit(String.format("  lw a0, %s\n", op1Str));
                            } else {
                                emit(String.format("  la a0, %s\n", op1Str));
                                emit("  lw a0, 0(a0)\n");
                            }
                            emit("  j done\n");
                        }
                        break;
                    case LLVMAdd:
                    case LLVMSub:
                    case LLVMMul:
                    case LLVMUDiv:
                    case LLVMSDiv:
                    case LLVMSRem:
                        opBinary(opcode, destReg, op1Str, op2Str);
                        break;
                    case LLVMStore:
                        opStore(op1Str, op2Str);
                        break;
                    case LLVMAlloca:
                        break;
                    case LLVMLoad:
                        opLoad(destReg, op1Str);
                        break;
                    case LLVMBr:
                        if (operandNum == 1) {
                            emit(String.format("  j %s\n", op1Str));
                        } else if (operandNum == 3) {
                            op1Str = prepareOperand(op1Str, "t2");
                            emit(String.format("  bnez %s, %s\n", op1Str, op3Str));
                            emit(String.format("  j %s\n", op2Str));
                        }
                        break;
                    case LLVMICmp:
                        opIcmp(LLVMGetICmpPredicate(inst), destReg, op1Str, op2Str);
                        break;
                    case LLVMZExt:
                        LLVMTypeRef srcType = LLVMTypeOf(op1);
                        int srcBits = LLVMGetIntTypeWidth(srcType);
                        String srcReg = prepareOperand(op1Str, "t0");
                        switch (srcBits) {
                            case 1:
                                emit(String.format("  andi %s, %s, 1\n", destReg, srcReg));
                                break;
                            case 8:
                                if (isOnStack(op1Str)) {
                                    emit(String.format("  lbu %s, %s\n", destReg, op1Str));
                                } else {
                                    emit(String.format("  andi %s, %s, 0xFF\n", destReg, srcReg));
                                }
                                break;
                            case 16:
                                if (isOnStack(op1Str)) {
                                    emit(String.format("  lhu %s, %s\n", destReg, op1Str));
                                } else {
                                    emit(String.format("  slli %s, %s, 16\n", destReg, srcReg));
                                    emit(String.format("  srli %s, %s, 16\n", destReg, destReg));
                                }
                                break;
                            default:
                                throw new RuntimeException("Unsupported zext bit width: " + srcBits);
                        }
                        break;
                    case LLVMXor:
                        if (LLVMIsAConstantInt(op2) != null && LLVMConstIntGetZExtValue(op2) == 1) {
                            emit(String.format("  xori %s, %s, 1\n", destReg, op1Str));
                        } else {
                            String reg1 = prepareOperand(op1Str, "t0");
                            String reg2 = prepareOperand(op2Str, "t1");
                            emit(String.format("  xor %s, %s, %s\n", destReg, reg1, reg2));
                        }
                        break;
                    case LLVMAnd:
                        emit(String.format("  and %s, %s, %s\n", destReg, op1Str, op2Str));
                        break;
                    default:
                        throw new RuntimeException("Unknown opcode: " + opcode);
                }
            }
            emit("\n");
        }

        emit("done:\n");
        emit(String.format("  addi sp, sp, %d\n", stackSize));
        emit("  li a7, 93\n");
        emit("  ecall\n");
    }

    private String getString(RegisterAllocator registerAllocator, LLVMValueRef op) {
        if (op == null) return null;

        if (LLVMIsAGlobalVariable(op) != null) {
            return LLVMGetValueName(op).getString();
        }

        if (LLVMIsAConstantInt(op) != null) {
            long val = LLVMConstIntGetSExtValue(op);
            return String.valueOf(val);
        }

        if (LLVMIsABasicBlock(op) != null) {
            return LLVMGetBasicBlockName(LLVMValueAsBasicBlock(op)).getString();
        }

        String varName = LLVMGetValueName(op).getString();
        return registerAllocator.getRegister(varName);
    }

}