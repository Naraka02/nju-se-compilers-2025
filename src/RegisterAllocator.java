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
    Map<LLVMBasicBlockRef, Set<String>> liveIn = new HashMap<>();
    Map<LLVMBasicBlockRef, Set<String>> liveOut = new HashMap<>();
    Map<LLVMBasicBlockRef, Set<String>> use = new HashMap<>();
    Map<LLVMBasicBlockRef, Set<String>> def = new HashMap<>();

    public void performLiveVariableAnalysis(List<LLVMBasicBlockRef> blocks) {
        for (LLVMBasicBlockRef block : blocks) {
            use.put(block, new HashSet<>());
            def.put(block, new HashSet<>());
            for (LLVMValueRef inst = LLVMGetFirstInstruction(block); inst != null; inst = LLVMGetNextInstruction(inst)) {
                String defVar = LLVMGetValueName(inst).getString();
                if (!defVar.isEmpty() && !def.get(block).contains(defVar)) {
                    def.get(block).add(defVar);
                }
                for (int i = 0; i < LLVMGetNumOperands(inst); i++) {
                    String useVar = LLVMGetValueName(LLVMGetOperand(inst, i)).getString();
                    System.out.println("useVar: " + useVar);
                    if (!useVar.isEmpty() && !def.get(block).contains(useVar)) {
                        use.get(block).add(useVar);
                    }
                }
            }
        }

        for (LLVMBasicBlockRef block : blocks) {
            liveIn.put(block, new HashSet<>());
            liveOut.put(block, new HashSet<>());
        }

        boolean changed;
        do {
            changed = false;
            for (LLVMBasicBlockRef block : blocks) {
                Set<String> oldLiveIn = new HashSet<>(liveIn.get(block));
                Set<String> oldLiveOut = new HashSet<>(liveOut.get(block));

                Set<LLVMBasicBlockRef> successors = getSuccessors(block);
                for (LLVMBasicBlockRef succ : successors) {
                    liveOut.get(block).addAll(liveIn.get(succ));
                }

                Set<String> newLiveIn = new HashSet<>(use.get(block));
                Set<String> liveOutMinusDef = new HashSet<>(liveOut.get(block));
                liveOutMinusDef.removeAll(def.get(block));
                newLiveIn.addAll(liveOutMinusDef);
                liveIn.put(block, newLiveIn);

                if (!liveIn.get(block).equals(oldLiveIn) || !liveOut.get(block).equals(oldLiveOut)) {
                    changed = true;
                }
            }
        } while (changed);

        int idx = 0;
        for (LLVMBasicBlockRef block : blocks) {
            for (String var : liveIn.get(block)) {
                if (!isBB(var, blocks)) {
                    addInterval(idx, var);
                }
            }
            idx++;
        }
    }

    private boolean isBB(String var, List<LLVMBasicBlockRef> blocks) {
        for (LLVMBasicBlockRef block : blocks) {
            if (LLVMGetBasicBlockName(block).getString().equals(var)) {
                return true;
            }
        }
        return false;
    }

    private Set<LLVMBasicBlockRef> getSuccessors(LLVMBasicBlockRef block) {
        Set<LLVMBasicBlockRef> successors = new HashSet<>();
        for (LLVMValueRef inst = LLVMGetFirstInstruction(block); inst != null; inst = LLVMGetNextInstruction(inst)) {
            if (LLVMGetInstructionOpcode(inst) == LLVMBr) {
                for (int i = 0; i < LLVMGetNumOperands(inst); i++) {
                    LLVMValueRef target = LLVMGetOperand(inst, i);
                    if (LLVMIsABasicBlock(target) != null) {
                        successors.add(LLVMValueAsBasicBlock(target));
                    }
                }
            }
        }
        return successors;
    }

    public void scanLifetime(LLVMValueRef func) {
        List<LLVMBasicBlockRef> blocks = new ArrayList<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            blocks.add(bb);
        }
        performLiveVariableAnalysis(blocks);

//        int index = 1;
//        for (LLVMBasicBlockRef bb : blocks) {
//            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
//                int operandNum = LLVMGetNumOperands(inst);
//                int opcode = LLVMGetInstructionOpcode(inst);
//                if (opcode == LLVMBr) {
//                    continue;
//                }
//                if (!LLVMGetValueName(inst).getString().isEmpty() && opcode != LLVMICmp) {
//                    String name = LLVMGetValueName(inst).getString();
//                    addInterval(index, name);
//                }
//                for (int i = 0; i < operandNum; i++) {
//                    LLVMValueRef operand = LLVMGetOperand(inst, i);
//                    String name = LLVMGetValueName(operand).getString();
//                    if (name.isEmpty()) {
//                        continue;
//                    }
//                    addInterval(index, name);
//                }
//                index++;
//            }
//        }
    }

    private void addInterval(int idx, String varName) {
        boolean found = false;
        for (LiveInterval interval : intervals) {
            if (interval.variable.equals(varName)) {
                interval.end = idx;
                found = true;
                break;
            }
        }
        if (!found) {
            intervals.add(new LiveInterval(idx, idx, null, varName));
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
