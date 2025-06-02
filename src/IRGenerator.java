import kotlin.Pair;
import org.llvm4j.llvm4j.*;
import org.llvm4j.llvm4j.Module;
import org.llvm4j.llvm4j.Type;
import org.llvm4j.optional.Option;
import java.io.File;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class IRGenerator extends SysYParserBaseVisitor<Value> {
    private final Context context = new Context();
    private final IRBuilder builder = context.newIRBuilder();
    private final Module module = context.newModule("module");
    private final IntegerType i32 = context.getInt32Type();
    private final IntegerType i1 = context.getInt1Type();
    private final ConstantInt zero = i32.getConstant(0, false);

    private final Deque<Map<String, Value>> symbolTable = new ArrayDeque<>();
    private final Deque<BasicBlock> breakTargets = new ArrayDeque<>();
    private final Deque<BasicBlock> continueTargets = new ArrayDeque<>();
    private final Map<String, FunctionType> functionTypes = new HashMap<>();
    private final Map<BasicBlock, Boolean> blockTerminatorMap = new HashMap<>();

    private Function currentFunction;
    private final Deque<BasicBlock> currentBlockStack = new ArrayDeque<>();

    public IRGenerator() {
        enterScope();
    }

    public Module getModule() {
        return module;
    }

    private void enterScope() {
        symbolTable.push(new HashMap<>());
    }

    private void leaveScope() {
        symbolTable.pop();
    }

    private void addSymbol(String name, Value value) {
        symbolTable.peek().put(name, value);
    }

    private Value findSymbol(String name) {
        for (Map<String, Value> scope : symbolTable) {
            if (scope.containsKey(name)) {
                return scope.get(name);
            }
        }
        throw new RuntimeException("Symbol not found: " + name);
    }

    @Override
    public Value visitFuncDef(SysYParser.FuncDefContext ctx) {
        enterScope();

        Type returnType = ctx.funcType().VOID() != null ?
                context.getVoidType() : i32;

        List<Type> paramTypes = new ArrayList<>();
        List<String> paramNames = new ArrayList<>();
        if (ctx.funcFParams() != null) {
            for (var param : ctx.funcFParams().funcFParam()) {
                paramTypes.add(i32);
                paramNames.add(param.IDENT().getText());
            }
        }

        FunctionType funcType = context.getFunctionType(
                returnType,
                paramTypes.toArray(new Type[0]),
                false
        );
        Function func = module.addFunction(ctx.IDENT().getText(), funcType);
        functionTypes.put(ctx.IDENT().getText(), funcType);

        currentFunction = func;

        BasicBlock entry = context.newBasicBlock(func.getName() + "Entry");
        currentBlockStack.push(entry);
        blockTerminatorMap.put(entry, false);
        func.addBasicBlock(entry);
        builder.positionAfter(entry);

        int index = 0;
        for (var param : func.getParameters()) {
            String name = paramNames.get(index);
            Value alloc = builder.buildAlloca(i32, Option.of(name + ".addr"));
            param.setName(name);
            builder.buildStore(alloc, param);
            addSymbol(name, alloc);
            index++;
        }

        visitBlock(ctx.block());

        leaveScope();
        currentFunction = null;

        if (!blockTerminatorMap.get(entry)) {
            if (returnType.isVoidType()) {
                builder.buildReturn(Option.empty());
            } else {
                builder.buildReturn(Option.of(i32.getConstant(0, false)));
            }
        }

        return func;
    }

    @Override
    public Value visitVarDef(SysYParser.VarDefContext ctx) {
        String name = ctx.IDENT().getText();

        if (currentFunction == null) {
            GlobalVariable gvar = module.addGlobalVariable(name, i32, Option.empty()).unwrap();
            if (ctx.initVal() != null) {
                Value init = visit(ctx.initVal());
                if (init.getType().getRef().equals(i1.getRef())) {
                    init = builder.buildZeroExt(init, i32, Option.of("zext"));
                }
                gvar.setInitializer((Constant) init);
            } else {
                gvar.setInitializer(i32.getConstant(0, false));
            }
            addSymbol(name, gvar);
        } else {
            Value alloc = builder.buildAlloca(i32, Option.of(name));
            if (ctx.initVal() != null) {
                Value init = visit(ctx.initVal());
                if (init.getType().getRef().equals(i1.getRef())) {
                    init = builder.buildZeroExt(init, i32, Option.of("zext"));
                }
                builder.buildStore(alloc, init);
            } else {
                builder.buildStore(alloc, i32.getConstant(0, false));
            }
            addSymbol(name, alloc);
        }
        return null;
    }

    @Override
    public Value visitBlockItem(SysYParser.BlockItemContext ctx) {
        if (blockTerminatorMap.get(currentBlockStack.peek())) {
            return null;
        }
        return visitChildren(ctx);
    }

    @Override
    public Value visitConstDef(SysYParser.ConstDefContext ctx) {
        String name = ctx.IDENT().getText();
        Value init = visit(ctx.constInitVal());
        if (init.getType().getRef().equals(i1.getRef())) {
            init = builder.buildZeroExt(init, i32, Option.of("zext"));
        }

        if (currentFunction == null) {
            GlobalVariable gvar = module.addGlobalVariable(name, i32, Option.empty()).unwrap();
            gvar.setInitializer((Constant) init);
            addSymbol(name, gvar);
        } else {
            Value alloc = builder.buildAlloca(i32, Option.of(name));
            builder.buildStore(alloc, init);
            addSymbol(name, alloc);
        }
        return null;
    }

    @Override
    public Value visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.RETURN() != null) {
            Value retVal = ctx.exp() != null ? visit(ctx.exp()) : null;
            if (retVal != null && retVal.getType().getRef().equals(i1.getRef())) {
                retVal = builder.buildZeroExt(retVal, i32, Option.of("zext"));
            }
            blockTerminatorMap.put(currentBlockStack.peek(), true);
            builder.buildReturn(Option.of(retVal));
        } else if (ctx.IF() != null) {
            handleIfStmt(ctx);
        } else if (ctx.WHILE() != null) {
            handleWhileStmt(ctx);
        } else if (ctx.ASSIGN() != null) {
            Value lhs = visit(ctx.lVal());
            Value rhs = visit(ctx.exp());
            if (rhs.getType().getRef().equals(i1.getRef())) {
                rhs = builder.buildZeroExt(rhs, i32, Option.of("zext"));
            }
            builder.buildStore(lhs, rhs);
        } else if (ctx.BREAK() != null) {
            BasicBlock breakBlock = breakTargets.peek();
            blockTerminatorMap.put(currentBlockStack.peek(), true);
            builder.buildBranch(breakBlock);
        } else if (ctx.CONTINUE() != null) {
            BasicBlock continueBlock = continueTargets.peek();
            blockTerminatorMap.put(currentBlockStack.peek(), true);
            builder.buildBranch(continueBlock);
        } else if (ctx.block() != null) {
            enterScope();
            visit(ctx.block());
            leaveScope();
        } else if (ctx.exp() != null) {
            visit(ctx.exp());
        }

        return null;
    }

    private void backPatch(List<Pair<BranchInstruction, Integer>> list, BasicBlock target) {
        for (var pair : list) {
            BranchInstruction addr = pair.getFirst();
            int index = pair.getSecond();
            addr.setSuccessor(target, index);
        }
    }

    private List<Pair<BranchInstruction, Integer>> merge(List<Pair<BranchInstruction, Integer>> list1, List<Pair<BranchInstruction, Integer>> list2) {
        List<Pair<BranchInstruction, Integer>> merged = new ArrayList<>(list1);
        merged.addAll(list2);
        return merged;
    }

    public static class BranchPatchInfo {
        public final List<Pair<BranchInstruction, Integer>> trueList;
        public final List<Pair<BranchInstruction, Integer>> falseList;

        public BranchPatchInfo(List<Pair<BranchInstruction, Integer>> trueList, List<Pair<BranchInstruction, Integer>> falseList) {
            this.trueList = trueList;
            this.falseList = falseList;
        }
    }

    @Override
    public Value visitCond(SysYParser.CondContext ctx) {
        if (ctx.exp() != null) {
            return visit(ctx.exp());
        } else {
            Value lhs = visit(ctx.cond(0));
            Value rhs = visit(ctx.cond(1));
            String op = ctx.getChild(1).getText();
            IntPredicate predicate = null;
            String name = null;
            switch (op) {
                case "<":
                    name = "LT";
                    predicate = IntPredicate.SignedLessThan;
                    break;
                case ">":
                    name = "GT";
                    predicate = IntPredicate.SignedGreaterThan;
                    break;
                case "<=":
                    name = "LE";
                    predicate = IntPredicate.SignedLessEqual;
                    break;
                case ">=":
                    name = "GE";
                    predicate = IntPredicate.SignedGreaterEqual;
                    break;
                case "==":
                    name = "Eq";
                    predicate = IntPredicate.Equal;
                    break;
                case "!=":
                    name = "Neq";
                    predicate = IntPredicate.NotEqual;
                    break;
                default: throw new RuntimeException("Unknown comparison operator: " + op);
            }
            if (lhs.getType().getRef().equals(i1.getRef())) {
                lhs = builder.buildZeroExt(lhs, i32, Option.of("conv"));
            }
            if (rhs.getType().getRef().equals(i1.getRef())) {
                rhs = builder.buildZeroExt(rhs, i32, Option.of("conv"));
            }
            return builder.buildIntCompare(predicate, lhs, rhs, Option.of(name));
        }
    }

    private BranchPatchInfo generateBranchPatch(SysYParser.CondContext ctx) {
        if (ctx.AND() != null) {
            BranchPatchInfo leftInfo = generateBranchPatch(ctx.cond(0));
            BasicBlock rhsBlock = context.newBasicBlock("land.lhs.true");
            currentFunction.addBasicBlock(rhsBlock);
            builder.positionAfter(rhsBlock);
            backPatch(leftInfo.trueList, rhsBlock);
            BranchPatchInfo rightInfo = generateBranchPatch(ctx.cond(1));
            return new BranchPatchInfo(rightInfo.trueList, merge(leftInfo.falseList, rightInfo.falseList));
        } else if (ctx.OR() != null) {
            BranchPatchInfo leftInfo = generateBranchPatch(ctx.cond(0));
            BasicBlock rhsBlock = context.newBasicBlock("lor.lhs.false");
            currentFunction.addBasicBlock(rhsBlock);
            builder.positionAfter(rhsBlock);
            backPatch(leftInfo.falseList, rhsBlock);
            BranchPatchInfo rightInfo = generateBranchPatch(ctx.cond(1));
            return new BranchPatchInfo(merge(leftInfo.trueList, rightInfo.trueList), rightInfo.falseList);
        } else if (ctx.exp() != null) {
            SysYParser.ExpContext expCtx = ctx.exp();
            if (expCtx.unaryOp() != null && expCtx.unaryOp().NOT() != null) {
                SysYParser.ExpContext childExp = expCtx.exp(0);
                SysYParser.CondContext childCond = new SysYParser.CondContext(ctx.getParent(), ctx.invokingState);
                childCond.addChild(childExp);
                BranchPatchInfo childInfo = generateBranchPatch(childCond);
                return new BranchPatchInfo(childInfo.falseList, childInfo.trueList);
            } else {
                return getBranchPatchInfo(ctx);
            }
        } else {
            return getBranchPatchInfo(ctx);
        }
    }

    private BranchPatchInfo getBranchPatchInfo(SysYParser.CondContext ctx) {
        Value cmp = visit(ctx);
        if (cmp.getType().getRef().equals(i32.getRef())) {
            cmp = builder.buildIntCompare(IntPredicate.NotEqual, cmp, zero, Option.of("tobool"));
        }
        BasicBlock trueBlock = context.newBasicBlock("cond.true");
        BasicBlock falseBlock = context.newBasicBlock("cond.false");
        BranchInstruction branch = builder.buildConditionalBranch(cmp, trueBlock, falseBlock);
        List<Pair<BranchInstruction, Integer>> trueList = new ArrayList<>();
        trueList.add(new Pair<>(branch, 0));
        List<Pair<BranchInstruction, Integer>> falseList = new ArrayList<>();
        falseList.add(new Pair<>(branch, 1));
        return new BranchPatchInfo(trueList, falseList);
    }

    private void handleIfStmt(SysYParser.StmtContext ctx) {
        BasicBlock trueBlock = context.newBasicBlock("IfTrue");
        BasicBlock falseBlock = context.newBasicBlock("IfFalse");
        BasicBlock exitBlock = context.newBasicBlock("IfMerge");
        blockTerminatorMap.put(trueBlock, false);
        blockTerminatorMap.put(falseBlock, false);
        blockTerminatorMap.put(exitBlock, false);

        BranchPatchInfo condInfo = generateBranchPatch(ctx.cond());
        backPatch(condInfo.trueList, trueBlock);
        backPatch(condInfo.falseList, falseBlock);

        currentFunction.addBasicBlock(trueBlock);
        builder.positionAfter(trueBlock);
        currentBlockStack.push(trueBlock);
        visit(ctx.stmt(0));
        if (!blockTerminatorMap.get(currentBlockStack.peek())) {
            builder.buildBranch(exitBlock);
        }
        currentBlockStack.pop();

        currentFunction.addBasicBlock(falseBlock);
        builder.positionAfter(falseBlock);
        currentBlockStack.push(falseBlock);
        if (ctx.ELSE() != null) {
            visit(ctx.stmt(1));
        }
        if (!blockTerminatorMap.get(currentBlockStack.peek())) {
            builder.buildBranch(exitBlock);
        }
        currentBlockStack.pop();

        currentFunction.addBasicBlock(exitBlock);
        builder.positionAfter(exitBlock);
    }

    private void handleWhileStmt(SysYParser.StmtContext ctx) {
        BasicBlock condBlock = context.newBasicBlock("WhileCond");
        BasicBlock bodyBlock = context.newBasicBlock("WhileLoop");
        BasicBlock exitBlock = context.newBasicBlock("WhileMerge");
        blockTerminatorMap.put(condBlock, false);
        blockTerminatorMap.put(bodyBlock, false);
        blockTerminatorMap.put(exitBlock, false);

        breakTargets.push(exitBlock);
        continueTargets.push(condBlock);

        currentFunction.addBasicBlock(condBlock);

        builder.buildBranch(condBlock);
        builder.positionAfter(condBlock);

        BranchPatchInfo condInfo = generateBranchPatch(ctx.cond());
        backPatch(condInfo.trueList, bodyBlock);
        backPatch(condInfo.falseList, exitBlock);

        currentFunction.addBasicBlock(bodyBlock);
        builder.positionAfter(bodyBlock);
        currentBlockStack.push(bodyBlock);
        visit(ctx.stmt(0));
        if (!blockTerminatorMap.get(currentBlockStack.peek())) {
            builder.buildBranch(condBlock);
        }
        currentBlockStack.pop();

        currentFunction.addBasicBlock(exitBlock);
        builder.positionAfter(exitBlock);
        breakTargets.pop();
        continueTargets.pop();
    }

    @Override
    public Value visitExp(SysYParser.ExpContext ctx) {
        if (ctx.lVal() != null) {
            Value lVal = visit(ctx.lVal());
            return builder.buildLoad(lVal, Option.of("AccessLoad"));
        } else if (ctx.unaryOp() != null) {
            if (ctx.getText().equals("-2147483648")) {
                return i32.getConstant(Integer.MIN_VALUE, false);
            }
            Value operand = visit(ctx.exp(0));
            switch (ctx.unaryOp().getText()) {
                case "-": return builder.buildIntSub(
                        i32.getConstant(0, false),
                        operand,
                        WrapSemantics.NoSigned,
                        Option.of("neg"));
                case "!":
                    if (operand.getType().getRef().equals(i32.getRef())) {
                        operand = builder.buildIntCompare(IntPredicate.NotEqual, operand, zero, Option.of("tobool"));
                    }
                    operand = builder.buildLogicalXor(operand, i1.getConstant(1, false), Option.of("lnot"));
                    return builder.buildZeroExt(operand, i32, Option.of("zext"));
                case "+": return operand;
                default: throw new RuntimeException("Unknown unary operator: " + ctx.unaryOp().getText());
            }
        } else if (ctx.IDENT() != null && ctx.L_PAREN() != null) {
            String funcName = ctx.IDENT().getText();
            Function function = module.getFunction(funcName).unwrap();

            List<Value> args = new ArrayList<>();
            if (ctx.funcRParams() != null) {
                for (var param : ctx.funcRParams().param()) {
                    args.add(visit(param));
                }
            }
            FunctionType functionType = functionTypes.get(funcName);
            if (functionType.getReturnType().isVoidType()) {
                return builder.buildCall(function, args.toArray(new Value[0]), Option.empty());
            } else {
                return builder.buildCall(function, args.toArray(new Value[0]), Option.of("call_" + funcName));
            }
        } else if (ctx.L_PAREN() != null) {
            return visit(ctx.exp(0));
        } else if (ctx.exp(1) != null) {
            Value lhs = visit(ctx.exp(0));
            Value rhs = visit(ctx.exp(1));
            String op = ctx.getChild(1).getText();
            switch (op) {
                case "*": return builder.buildIntMul(lhs, rhs, WrapSemantics.Unspecified, Option.of("Mul"));
                case "/": return builder.buildSignedDiv(lhs, rhs, false, Option.of("Div"));
                case "%": return builder.buildSignedRem(lhs, rhs, Option.of("Mod"));
                case "+": return builder.buildIntAdd(lhs, rhs, WrapSemantics.Unspecified, Option.of("Add"));
                case "-": return builder.buildIntSub(lhs, rhs, WrapSemantics.Unspecified, Option.of("Sub"));
                default: throw new RuntimeException("Unknown operator: " + op);
            }
        } else if (ctx.number() != null) {
            return visit(ctx.number());
        }
        throw new RuntimeException("Unsupported expression" + ctx.getText());
    }

    @Override
    public Value visitLVal(SysYParser.LValContext ctx) {
        return findSymbol(ctx.IDENT().getText());
    }

    @Override
    public Value visitNumber(SysYParser.NumberContext ctx) {
        String numText = ctx.INTEGER_CONST().getText();
        long value;
        if (numText.startsWith("0x") || numText.startsWith("0X")) {
            value = Long.parseLong(numText.substring(2), 16);
        } else if (numText.length() > 1 && numText.startsWith("0")) {
            value = Long.parseLong(numText.substring(1), 8);
        } else {
            value = Long.parseLong(numText);
        }

        int intValue = (int) value;
        return i32.getConstant(intValue, false);
    }

    public void generateIR(File outputFile) {
        IROptimizer optimizer = new IROptimizer();
        //optimizer.optimize(module).dump(Option.of(outputFile));
        module.dump(Option.of(outputFile));
    }
}