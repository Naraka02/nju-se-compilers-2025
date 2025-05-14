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
            "t3", "s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7",
            "s8", "s9", "s10", "s11", "a1", "a2", "a3", "a4", "a5",
            "a6"
    };

    private int stackOffset = 0;
    private static final int NUM_REGISTERS = registerPool.length;
    private final List<LiveInterval> active = new ArrayList<>();
    private final List<LiveInterval> intervals = new ArrayList<>();
    private final Deque<String> freeRegisters = new ArrayDeque<>(List.of(registerPool));

    public void scanLifetime(LLVMValueRef func) {
        Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = buildCFG(func);
        Map<LLVMBasicBlockRef, Set<String>> useMap = new HashMap<>();
        Map<LLVMBasicBlockRef, Set<String>> defMap = new HashMap<>();
        Map<LLVMBasicBlockRef, Integer> bbEndIndices = new HashMap<>();
        Map<LLVMBasicBlockRef, Set<String>> inMap = new HashMap<>();
        Map<LLVMBasicBlockRef, Set<String>> outMap = new HashMap<>();

        int index = 1;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            Set<String> def = new HashSet<>();
            Set<String> use = new HashSet<>();
            List<LLVMValueRef> instructions = new ArrayList<>();

            for (LLVMValueRef inst = LLVMGetLastInstruction(bb); inst != null; inst = LLVMGetPreviousInstruction(inst)) {
                instructions.add(inst);
            }

            for (LLVMValueRef inst : instructions) {
                int numOperands = LLVMGetNumOperands(inst);
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    String name = LLVMGetValueName(operand).getString();
                    if (!name.isEmpty() && !def.contains(name)) {
                        use.add(name);
                    }
                }

                String resultName = LLVMGetValueName(inst).getString();
                if (!resultName.isEmpty()) {
                    def.add(resultName);
                }
            }

            useMap.put(bb, use);
            defMap.put(bb, def);

            int bbStartIndex = index;
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                index++;
            }
            int bbEndIndex = index - 1;
            bbEndIndices.put(bb, bbEndIndex);
        }

        for (LLVMBasicBlockRef bb : cfg.keySet()) {
            inMap.put(bb, new HashSet<>());
            outMap.put(bb, new HashSet<>());
        }

        boolean changed;
        do {
            changed = false;
            for (LLVMBasicBlockRef bb : cfg.keySet()) {
                Set<String> oldOut = new HashSet<>(outMap.get(bb));

                Set<String> newOut = new HashSet<>();
                for (LLVMBasicBlockRef succ : cfg.get(bb)) {
                    newOut.addAll(inMap.get(succ));
                }
                outMap.put(bb, newOut);

                Set<String> in = new HashSet<>(useMap.get(bb));
                Set<String> outMinusDef = new HashSet<>(newOut);
                outMinusDef.removeAll(defMap.get(bb));
                in.addAll(outMinusDef);

                if (!in.equals(inMap.get(bb))) {
                    inMap.put(bb, in);
                    changed = true;
                }
            }
        } while (changed);

        Map<String, Integer> varStarts = new HashMap<>();
        Map<String, Integer> varEnds = new HashMap<>();

        index = 1;
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb); inst != null; inst = LLVMGetNextInstruction(inst)) {
                String resultName = LLVMGetValueName(inst).getString();
                if (!resultName.isEmpty()) {
                    varStarts.put(resultName, index);
                    varEnds.put(resultName, Math.max(varEnds.getOrDefault(resultName, 0), index));
                }

                int numOperands = LLVMGetNumOperands(inst);
                for (int i = 0; i < numOperands; i++) {
                    LLVMValueRef operand = LLVMGetOperand(inst, i);
                    String name = LLVMGetValueName(operand).getString();
                    if (!name.isEmpty()) {
                        varEnds.put(name, Math.max(varEnds.getOrDefault(name, 0), index));
                    }
                }
                index++;
            }
        }

        for (LLVMBasicBlockRef bb : cfg.keySet()) {
            Set<String> out = outMap.get(bb);
            int bbEndIndex = bbEndIndices.get(bb);
            for (String var : out) {
                if (varEnds.containsKey(var)) {
                    int currentEnd = varEnds.get(var);
                    if (bbEndIndex > currentEnd) {
                        varEnds.put(var, bbEndIndex);
                    }
                }
            }
        }

        for (String var : varStarts.keySet()) {
            int start = varStarts.get(var);
            int end = varEnds.getOrDefault(var, start);
            intervals.add(new LiveInterval(start, end, null, var));
        }

        for (String var : varEnds.keySet()) {
            if (!varStarts.containsKey(var)) {
                intervals.add(new LiveInterval(0, varEnds.get(var), null, var));
            }
        }
    }

    private Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> buildCFG(LLVMValueRef func) {
        Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = new HashMap<>();
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(func); bb != null; bb = LLVMGetNextBasicBlock(bb)) {
            List<LLVMBasicBlockRef> successors = new ArrayList<>();
            LLVMValueRef terminator = LLVMGetLastInstruction(bb);
            if (terminator != null && LLVMGetInstructionOpcode(terminator) == LLVMBr) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succBB = LLVMGetSuccessor(terminator, i);
                    successors.add(succBB);
                }
            }
            cfg.put(bb, successors);
        }
        return cfg;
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
        Iterator<LiveInterval> iterator = active.iterator();
        while (iterator.hasNext()) {
            LiveInterval activeInterval = iterator.next();
            if (activeInterval.end >= interval.start) {
                break;
            }
            freeRegisters.push(activeInterval.register);
            iterator.remove();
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
            active.sort(Comparator.comparingInt(i -> i.end));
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