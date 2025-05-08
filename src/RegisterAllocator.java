import org.bytedeco.llvm.LLVM.*;
import org.llvm4j.llvm4j.*;
import org.llvm4j.llvm4j.Module;
import static org.bytedeco.llvm.global.LLVM.*;

public class RegisterAllocator {
    private int stackSize = 0;

    public void allocate() {

    }

    public int getStackSize(LLVMValueRef func) {
        int variableNum = 0;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int opcode = LLVMGetInstructionOpcode(inst);
                if (opcode == LLVMAlloca || opcode == LLVMLoad || opcode == LLVMAdd) {
                    variableNum++;
                }
            }
        }
        stackSize = variableNum * 4;
        stackSize = ((stackSize + 15) / 16) * 16;
        return stackSize;
    }
}
