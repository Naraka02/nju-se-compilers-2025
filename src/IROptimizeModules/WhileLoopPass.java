package IROptimizeModules;

import org.bytedeco.llvm.LLVM.LLVMBasicBlockRef;
import org.bytedeco.llvm.LLVM.LLVMModuleRef;
import org.bytedeco.llvm.LLVM.LLVMValueRef;
import org.bytedeco.llvm.LLVM.LLVMBuilderRef;
import org.bytedeco.llvm.global.LLVM;

import java.util.*;

import static org.bytedeco.llvm.global.LLVM.*;

public class WhileLoopPass {
    // 循环信息结构
    private static class LoopInfo {
        LLVMBasicBlockRef header;
        Set<LLVMBasicBlockRef> body = new HashSet<>();
        Map<LLVMValueRef, Integer> inductionVars = new HashMap<>();
        int startValue = 0;
        int step = 1;
        int endValue = 0;
        boolean increasing = true;
        boolean isInfinite = false;
        int tripCount = -1; // -1 表示未知
    }

    private final LLVMValueRef mainFunc;
    private final LLVMModuleRef module;
    private final LLVMBuilderRef builder;
    private boolean optimized = false;

    // 控制流图结构
    private final Map<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> cfg = new HashMap<>();
    private final Map<LLVMBasicBlockRef, LoopInfo> loopInfoMap = new HashMap<>();
    private final Set<LLVMBasicBlockRef> loopHeaders = new HashSet<>();

    // 常量存储
    private final Map<String, Integer> constValues = new HashMap<>();

    // 待删除基本块列表
    private final Set<LLVMBasicBlockRef> blocksToRemove = new HashSet<>();

    public boolean isOptimized() {
        return optimized;
    }

    public WhileLoopPass(LLVMModuleRef moduleRef) {
        this.module = moduleRef;
        this.mainFunc = LLVMGetNamedFunction(moduleRef, "main");
        this.builder = LLVMCreateBuilder();
        collectConstants();
    }

    public void run() {
        if (mainFunc == null) return;

        // 构建控制流图
        buildCFG();

        // 识别循环
        findNaturalLoops();

        // 分析循环
        analyzeLoops();

        // 优化循环
        optimizeLoops();

        // 移除标记的块
        removeMarkedBlocks();
    }

    private void buildCFG() {
        cfg.clear();

        // 遍历所有基本块
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
             bb != null;
             bb = LLVMGetNextBasicBlock(bb)) {

            List<LLVMBasicBlockRef> successors = new ArrayList<>();
            LLVMValueRef terminator = LLVMGetBasicBlockTerminator(bb);

            if (terminator != null) {
                int numSuccessors = LLVMGetNumSuccessors(terminator);
                for (int i = 0; i < numSuccessors; i++) {
                    LLVMBasicBlockRef succ = LLVMGetSuccessor(terminator, i);
                    successors.add(succ);
                }
            }

            cfg.put(bb, successors);
        }
    }

    private void findNaturalLoops() {
        loopInfoMap.clear();
        loopHeaders.clear();
        Map<LLVMBasicBlockRef, Integer> depthMap = new HashMap<>();
        Map<LLVMBasicBlockRef, LLVMBasicBlockRef> parentMap = new HashMap<>();
        Queue<LLVMBasicBlockRef> queue = new LinkedList<>();

        LLVMBasicBlockRef entryBlock = LLVMGetEntryBasicBlock(mainFunc);
        queue.add(entryBlock);
        depthMap.put(entryBlock, 0);
        parentMap.put(entryBlock, null);

        // 广度优先遍历构建深度映射
        while (!queue.isEmpty()) {
            LLVMBasicBlockRef current = queue.poll();
            int currentDepth = depthMap.get(current);

            for (LLVMBasicBlockRef succ : cfg.getOrDefault(current, Collections.emptyList())) {
                if (!depthMap.containsKey(succ)) {
                    depthMap.put(succ, currentDepth + 1);
                    parentMap.put(succ, current);
                    queue.add(succ);
                } else {
                    // 检测回边（succ的深度 <= 当前块深度）
                    int succDepth = depthMap.get(succ);
                    if (succDepth < currentDepth) {
                        // 找到循环
                        LoopInfo loopInfo = new LoopInfo();
                        loopInfo.header = succ;
                        loopInfo.body.add(current);
                        loopInfoMap.put(succ, loopInfo);
                        loopHeaders.add(succ);
                    }
                }
            }
        }

        // 为每个循环填充循环体
        for (LLVMBasicBlockRef header : loopHeaders) {
            LoopInfo loopInfo = loopInfoMap.get(header);

            // 从循环头回溯找到整个循环体
            traverseLoopBody(header, loopInfo.body, new HashSet<>(loopInfo.body));
        }
    }

    private void traverseLoopBody(LLVMBasicBlockRef currentBlock,
                                  Set<LLVMBasicBlockRef> loopBody,
                                  Set<LLVMBasicBlockRef> visited) {
        // 获取当前块的所有前驱
        for (LLVMBasicBlockRef predecessor : findPredecessors(currentBlock)) {
            // 如果前驱不在循环体中且没有被访问过
            if (!loopBody.contains(predecessor) && visited.add(predecessor)) {
                loopBody.add(predecessor);
                traverseLoopBody(predecessor, loopBody, visited);
            }
        }
    }

    private List<LLVMBasicBlockRef> findPredecessors(LLVMBasicBlockRef block) {
        List<LLVMBasicBlockRef> predecessors = new ArrayList<>();
        for (Map.Entry<LLVMBasicBlockRef, List<LLVMBasicBlockRef>> entry : cfg.entrySet()) {
            if (entry.getValue().contains(block)) {
                predecessors.add(entry.getKey());
            }
        }
        return predecessors;
    }

    private void analyzeLoops() {
        for (LLVMBasicBlockRef header : loopHeaders) {
            LoopInfo loopInfo = loopInfoMap.get(header);

            // 分析循环控制条件
            analyzeLoopControl(loopInfo);

            // 分析循环归纳变量
            analyzeInductionVars(loopInfo);

            // 计算循环迭代次数
            calculateTripCount(loopInfo);
        }
    }

    private void analyzeLoopControl(LoopInfo loopInfo) {
        LLVMBasicBlockRef header = loopInfo.header;
        LLVMValueRef terminator = LLVMGetBasicBlockTerminator(header);

        if (LLVMIsABranchInst(terminator) == null || LLVMIsConditional(terminator) == 0) {
            // 不是条件分支，可能是无条件分支或函数返回
            loopInfo.isInfinite = true;
            return;
        }

        LLVMValueRef condition = LLVMGetOperand(terminator, 0);
        int opcode = LLVMGetInstructionOpcode(condition);

        if (opcode != LLVMICmp) {
            // 条件不是比较指令，无法分析
            loopInfo.isInfinite = true;
            return;
        }

        int cmpType = LLVMGetICmpPredicate(condition);
        LLVMValueRef lhs = LLVMGetOperand(condition, 0);
        LLVMValueRef rhs = LLVMGetOperand(condition, 1);

        // 检查是否为归纳变量比较
        Integer inductionVar = findInductionVar(lhs, rhs, loopInfo);

        if (inductionVar != null) {
            loopInfo.increasing = (cmpType == LLVMIntSLT || cmpType == LLVMIntSLE);
            loopInfo.endValue = getConstantValue(rhs);
        } else {
            // 无法识别归纳变量
            loopInfo.isInfinite = true;
        }
    }

    private Integer findInductionVar(LLVMValueRef lhs, LLVMValueRef rhs, LoopInfo loopInfo) {
        String lhsName = LLVMGetValueName(lhs).getString();
        String rhsName = LLVMGetValueName(rhs).getString();

        // 检查lhs是否为归纳变量
        if (lhsName != null && loopInfo.inductionVars.containsKey(lhs)) {
            return loopInfo.inductionVars.get(lhs);
        }

        // 检查rhs是否为归纳变量
        if (rhsName != null && loopInfo.inductionVars.containsKey(rhs)) {
            return loopInfo.inductionVars.get(rhs);
        }

        // 检查变量是否在常量值中
        if (lhsName != null && constValues.containsKey(lhsName)) {
            return constValues.get(lhsName);
        }

        if (rhsName != null && constValues.containsKey(rhsName)) {
            return constValues.get(rhsName);
        }

        // 无法识别
        return null;
    }

    private void analyzeInductionVars(LoopInfo loopInfo) {
        for (LLVMBasicBlockRef bb : loopInfo.body) {
            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb);
                 inst != null;
                 inst = LLVMGetNextInstruction(inst)) {

                int opcode = LLVMGetInstructionOpcode(inst);
                if (LLVMIsABinaryOperator(inst) != null) {
                    // 二元操作可能改变归纳变量
                    String varName = LLVMGetValueName(inst).getString();
                    if (varName != null) {
                        // 检查是否使用了归纳变量
                        for (int i = 0; i < LLVMGetNumOperands(inst); i++) {
                            LLVMValueRef operand = LLVMGetOperand(inst, i);
                            String operandName = LLVMGetValueName(operand).getString();

                            if (operandName != null && loopInfo.inductionVars.containsKey(operand)) {
                                int step = analyzeStep(inst);
                                loopInfo.step = step;
                                loopInfo.inductionVars.put(inst,
                                        loopInfo.inductionVars.get(operand) + step);
                            }
                        }
                    }
                }
            }
        }
    }


    private int analyzeStep(LLVMValueRef inst) {
        int opcode = LLVMGetInstructionOpcode(inst);
        if (opcode == LLVMAdd) {
            // 获取第二个操作数
            LLVMValueRef operand = LLVMGetOperand(inst, 1);
            return getConstantValue(operand);
        } else if (opcode == LLVMSub) {
            LLVMValueRef operand = LLVMGetOperand(inst, 1);
            return -getConstantValue(operand);
        }
        return 0;
    }

    private void calculateTripCount(LoopInfo loopInfo) {
        if (loopInfo.isInfinite || loopInfo.step == 0) {
            loopInfo.tripCount = -1; // 未知
            return;
        }

        int start = loopInfo.startValue;
        int end = loopInfo.endValue;
        int step = loopInfo.step;
        boolean increasing = loopInfo.increasing;

        // 无效循环范围检查
        if ((increasing && step < 0) || (!increasing && step > 0)) {
            loopInfo.tripCount = 0; // 无效步长方向，循环不可达
            return;
        }

        if (increasing) {
            if (start >= end) {
                loopInfo.tripCount = 0;
            } else {
                int diff = end - start;
                loopInfo.tripCount = (diff + step - 1) / step;
            }
        } else {
            if (start <= end) {
                loopInfo.tripCount = 0;
            } else {
                int diff = start - end;
                loopInfo.tripCount = (diff - step - 1) / (-step);
            }
        }
    }

    private void optimizeLoops() {
        for (LLVMBasicBlockRef header : loopHeaders) {
            LoopInfo loopInfo = loopInfoMap.get(header);

            // 优化不可达循环 (trip count = 0)
            if (loopInfo.tripCount == 0) {
                optimizeUnreachableLoop(loopInfo);
                optimized = true;
            }
            // 优化单次循环 (trip count = 1)
            else if (loopInfo.tripCount == 1) {
                optimizeSingleIterationLoop(loopInfo);
                optimized = true;
            }
            // 处理无限循环
            else if (loopInfo.isInfinite) {
                // 标记为可删除（如果需要）
                // blocksToRemove.addAll(loopInfo.body);
                // blocksToRemove.add(header);
            }
        }
    }

    private void optimizeUnreachableLoop(LoopInfo loopInfo) {
        // 1. 修改循环头前的分支指令，跳过整个循环
        LLVMBasicBlockRef header = loopInfo.header;
        LLVMValueRef headerTerminator = LLVMGetBasicBlockTerminator(header);

        // 找到进入循环头的前驱
        LLVMBasicBlockRef enterBlock = null;
        for (LLVMBasicBlockRef pred : findPredecessors(header)) {
            if (!loopInfo.body.contains(pred)) {
                enterBlock = pred;
                break;
            }
        }

        if (enterBlock != null) {
            LLVMValueRef enterTerminator = LLVMGetBasicBlockTerminator(enterBlock);
            if (enterTerminator != null) {
                // 找到不进入循环的分支（false分支）
                int numSuccessors = LLVMGetNumSuccessors(enterTerminator);
                if (numSuccessors == 1) {
                    // 无条件分支到循环头，改为分支到循环外
                    LLVMBasicBlockRef exitBlock = findLoopExit(loopInfo);
                    if (exitBlock != null) {
                        LLVMSetSuccessor(enterTerminator, 0, exitBlock);
                    }
                } else if (numSuccessors == 2) {
                    // 条件分支
                    LLVMBasicBlockRef falseBranch = LLVMGetSuccessor(enterTerminator, 1);
                    if (falseBranch.equals(header)) {
                        // 如果是header在false分支，改为到true分支
                        LLVMBasicBlockRef trueBranch = LLVMGetSuccessor(enterTerminator, 0);
                        LLVMSetSuccessor(enterTerminator, 0, trueBranch);
                        LLVMSetSuccessor(enterTerminator, 1, trueBranch);
                    } else {
                        // 如果header在true分支，改为只到false分支
                        LLVMBasicBlockRef otherBranch = falseBranch.equals(header) ?
                                LLVMGetSuccessor(enterTerminator, 0) : falseBranch;
                        LLVMSetSuccessor(enterTerminator, 0, otherBranch);
                        LLVMSetSuccessor(enterTerminator, 1, otherBranch);
                    }
                }
            }
        }

        // 2. 标记循环体内所有块为待删除
        blocksToRemove.add(header);
        blocksToRemove.addAll(loopInfo.body);
    }

    private void optimizeSingleIterationLoop(LoopInfo loopInfo) {
        // 1. 修改循环头的终止指令为无条件跳转到循环出口
        LLVMBasicBlockRef header = loopInfo.header;
        LLVMValueRef terminator = LLVMGetBasicBlockTerminator(header);

        LLVMBasicBlockRef exitBlock = findLoopExit(loopInfo);
        if (exitBlock != null) {
            LLVMBasicBlockRef nextBlock = cfg.get(header).get(0);
            LLVMBasicBlockRef currentBlock = LLVMGetInstructionParent(terminator);
            LLVMPositionBuilderAtEnd(builder, currentBlock);
            LLVMBuildBr(builder, nextBlock);
            LLVMInstructionEraseFromParent(terminator);

            // 2. 修改其他分支，跳过循环头
            for (LLVMBasicBlockRef pred : findPredecessors(header)) {
                LLVMValueRef predTerm = LLVMGetBasicBlockTerminator(pred);
                int numSuccessors = LLVMGetNumSuccessors(predTerm);
                if (numSuccessors == 1) {
                    LLVMSetSuccessor(predTerm, 0, nextBlock);
                } else if (numSuccessors == 2) {
                    if (LLVMGetSuccessor(predTerm, 0) == header) {
                            LLVMSetSuccessor(predTerm, 0, nextBlock);
                    }
                    if (LLVMGetSuccessor(predTerm, 1) == header) {
                        LLVMSetSuccessor(predTerm, 1, nextBlock);
                    }
                }
            }

            // 3. 标记循环体内其他块（除第一个块）为待删除
            LLVMBasicBlockRef firstBodyBlock = cfg.get(header).get(0);
            for (LLVMBasicBlockRef bb : loopInfo.body) {
                if (!bb.equals(header) && !bb.equals(firstBodyBlock)) {
                    blocksToRemove.add(bb);
                }
            }
        }
    }

    private LLVMBasicBlockRef findLoopExit(LoopInfo loopInfo) {
        // 找到不指向循环体内任何块的分支
        for (LLVMBasicBlockRef bb : loopInfo.body) {
            for (LLVMBasicBlockRef succ : cfg.get(bb)) {
                if (!loopInfo.body.contains(succ) && !succ.equals(loopInfo.header)) {
                    return succ;
                }
            }
        }

        // 检查循环头
        for (LLVMBasicBlockRef succ : cfg.get(loopInfo.header)) {
            if (!loopInfo.body.contains(succ)) {
                return succ;
            }
        }

        return null;
    }

    private void removeMarkedBlocks() {
        for (LLVMBasicBlockRef block : blocksToRemove) {
            // 删除块中的所有指令
            LLVMValueRef inst = LLVMGetFirstInstruction(block);
            while (inst != null) {
                LLVMValueRef next = LLVMGetNextInstruction(inst);
                LLVMInstructionEraseFromParent(inst);
                inst = next;
            }

            // 从函数中删除基本块
            LLVMRemoveBasicBlockFromParent(block);
        }
    }

    private void collectConstants() {
        constValues.clear();

        // 收集全局常量
        for (LLVMValueRef global = LLVMGetFirstGlobal(module);
             global != null;
             global = LLVMGetNextGlobal(global)) {

            if (LLVMIsGlobalConstant(global) != 0) {
                String name = LLVMGetValueName(global).getString();
                LLVMValueRef init = LLVMGetInitializer(global);
                if (LLVMIsAConstantInt(init) != null) {
                    int value = (int) LLVMConstIntGetZExtValue(init);
                    constValues.put(name, value);
                }
            }
        }

        // 收集函数内的常量
        for (LLVMBasicBlockRef bb = LLVMGetFirstBasicBlock(mainFunc);
             bb != null;
             bb = LLVMGetNextBasicBlock(bb)) {

            for (LLVMValueRef inst = LLVMGetFirstInstruction(bb);
                 inst != null;
                 inst = LLVMGetNextInstruction(inst)) {

                if (LLVMIsAConstant(inst) != null && LLVMIsAInstruction(inst) != null) {
                    String name = LLVMGetValueName(inst).getString();
                    if (name != null && !name.isEmpty()) {
                        if (LLVMIsAConstantInt(inst) != null) {
                            constValues.put(name, (int) LLVMConstIntGetZExtValue(inst));
                        } else if (LLVMIsAConstantFP(inst) != null) {
                            // 忽略浮点数
                        }
                    }
                }
            }
        }
    }

    private int getConstantValue(LLVMValueRef value) {
        if (LLVMIsAConstantInt(value) != null) {
            return (int) LLVMConstIntGetZExtValue(value);
        }

        String name = LLVMGetValueName(value).getString();
        if (name != null && constValues.containsKey(name)) {
            return constValues.get(name);
        }

        return 0;
    }
}