import kotlin.Pair;
import org.llvm4j.llvm4j.Module;
import org.bytedeco.llvm.LLVM.*;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class RegisterAllocator {
    private class LiveInterval {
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

    private static String[] registerPool = {
            "s0", "s1", "a1", "a2", "a3", "a4", "a5",
            "a6", "a7", "s2", "s3", "s4", "s5", "s6", "s7",
            "s8", "s9", "s10", "s11", "t3", "t4", "t5", "t6"
    };

    private int stackOffset = 0;
    private static final int NUM_REGISTERS = registerPool.length;
    private List<LiveInterval> active = new ArrayList<>();
    private List<LiveInterval> intervals = new ArrayList<>();
    private Deque<String> freeRegisters = new ArrayDeque<>(List.of(registerPool));

    public void scanLifetime(LLVMValueRef func) {
        int index = 1;
            for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
                for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                    int operandNum = LLVMGetNumOperands(inst);
                    if (LLVMGetValueName(inst) != null) {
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
            LiveInterval oldInterval = active.get(i);
            if (oldInterval.end < interval.start) {
                freeRegisters.push(oldInterval.register);
                active.remove(i);
            } else {
                break;
            }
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
                if (interval.register.equals("a1")) {
                    System.out.println("name: " + name);
                }
                return interval.register;
            }
        }
        return name;
    }
}
