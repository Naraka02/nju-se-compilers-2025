import kotlin.Pair;
import org.llvm4j.llvm4j.Module;
import org.bytedeco.llvm.LLVM.*;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class RegisterAllocator {
    private static class LiveInterval {
        int start;
        int end;
        String register;
        String variable;

        public LiveInterval(int start, int end, String register, String variable) {
            this.start = start;
            this.end = end;
            this.register = register;
            this.variable = variable;
        }
    }

    private static final String[] registerPool = {
            "t3", "s0", "s1" , "s2", "s3", "s4", "s5", "s6", "s7",
            "s8", "s9", "s10", "s11", "a1", "a2", "a3", "a4", "a5",
            "a6"
    };

    private int stackOffset = 0;
    private static final int NUM_REGISTERS = registerPool.length;
    private final List<LiveInterval> active = new ArrayList<>();
    private final List<LiveInterval> intervals = new ArrayList<>();
    private final Deque<String> freeRegisters = new ArrayDeque<>(List.of(registerPool));

    public void scanLifetime(LLVMValueRef func) {
        int index = 1;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                int operandNum = LLVMGetNumOperands(inst);
                int opcode = LLVMGetInstructionOpcode(inst);
                if (opcode == LLVMBr) {
                    continue;
                }
                if (!LLVMGetValueName(inst).getString().isEmpty() || opcode != LLVMICmp) {
                    String name = LLVMGetValueName(inst).getString();
                    boolean isPresent = false;
                    for (LiveInterval interval : intervals) {
                        if (interval.variable.equals(name)) {
                            interval.end = index;
                            isPresent = true;
                            break;
                        }
                    }
                    if (!isPresent) {
                        intervals.add(new LiveInterval(index, index, null, name));
                    }
                }
                for (int i = 0; i < operandNum; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    String name = LLVMGetValueName(operand).getString();
                    if (LLVMIsAInstruction(operand) != null) {
                        boolean isPresent = false;
                        for (LiveInterval interval : intervals) {
                            if (interval.variable.equals(name)) {
                                interval.end = index;
                                isPresent = true;
                                break;
                            }
                        }
                        if (!isPresent) {
                            intervals.add(new LiveInterval(index, index, null, name));
                        }

                    }
                }
                index++;
            }
        }
    }

    public int allocate() {
        intervals.sort(Comparator.comparingInt(i -> i.start));
        for (LiveInterval interval : intervals) {
            System.out.println("Interval: " + interval.variable + " [" + interval.start + ", " + interval.end + "]");
            expireOldIntervals(interval);
            if (active.size() == NUM_REGISTERS) {
                spillAtInterval(interval);
            } else {
                interval.register = freeRegisters.poll();
                active.add(interval);
                active.sort(Comparator.comparingInt(i -> i.end));
            }
        }
        return (stackOffset + 15) / 16 * 16;
    }

    private void expireOldIntervals(LiveInterval interval) {
        for (int i = 0; i < active.size(); i++) {
            LiveInterval activeInterval = active.get(i);
            if (activeInterval.end >= interval.start) {
                return;
            }
            freeRegisters.push(activeInterval.register);
            active.remove(i);
            i--;
        }
    }

    private void spillAtInterval(LiveInterval interval) {
        LiveInterval spilled = active.get(active.size() - 1);
        if (spilled.end > interval.end) {
            interval.register = spilled.register;
            spilled.register = String.format("%d(sp)", stackOffset);
            stackOffset += 4;
            active.remove(spilled);
            active.add(interval);
        } else {
            interval.register = String.format("%d(sp)", stackOffset);
            stackOffset += 4;
        }
    }

    public String getRegister(String name) {
        for (LiveInterval interval : intervals) {
            if (interval.variable.equals(name)) {
                return interval.register;
            }
        }
        return name;
    }

    public void printStats() {
        System.out.println("Stack offset: " + stackOffset);
        System.out.println("Free registers: " + freeRegisters);
        System.out.println("Active intervals: ");
        for (LiveInterval interval : active) {
            System.out.println("  " + interval.variable + ": " + interval.register);
        }
    }
}
