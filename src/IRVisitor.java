import kotlin.Pair;
import org.llvm4j.llvm4j.*;
import org.llvm4j.llvm4j.ArrayType;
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

public class IRVisitor extends SysYParserBaseVisitor<Value> {
    private final Context context = new Context();
    private final IRBuilder builder = context.newIRBuilder();
    private final Module module = context.newModule("module");
    private final IntegerType i32 = context.getInt32Type();
    private final ConstantInt zero = i32.getConstant(0, false);

    private final Deque<Map<String, Value>> symbolTable = new ArrayDeque<>();
    private final Deque<BasicBlock> breakTargets = new ArrayDeque<>();
    private final Deque<BasicBlock> continueTargets = new ArrayDeque<>();
    private final Map<String, FunctionType> functionTypes = new HashMap<>();
    private final Deque<Map<String, Value>> constantTable = new ArrayDeque<>();
    private final BasicBlock placeholder = context.newBasicBlock("placeholder");

    private Function currentFunction;
    private Type currentReturnType = i32;

    public IRVisitor() {
        enterScope(); // Global scope
    }

    private void enterScope() {
        symbolTable.push(new HashMap<>());
        constantTable.push(new HashMap<>());
    }

    private void leaveScope() {
        symbolTable.pop();
        constantTable.pop();
    }

    private void addSymbol(String name, Value value) {
        if (symbolTable.peek().containsKey(name)) {
            throw new RuntimeException("Duplicate symbol: " + name);
        }
        symbolTable.peek().put(name, value);
    }

    private Value findSymbol(String name) {
        for (Map<String, Value> scope : symbolTable) {
            if (scope.containsKey(name)) {
                return scope.get(name);
            }
        }
        throw new RuntimeException("Undefined symbol: " + name);
    }

    @Override
    public Value visitFuncDef(SysYParser.FuncDefContext ctx) {
        enterScope();

        Type returnType = ctx.funcType().VOID() != null ?
                context.getVoidType() : i32;
        currentReturnType = returnType;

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
        func.addBasicBlock(entry);
        builder.positionAfter(entry);

        int index = 0;
        for (var param : func.getParameters()) {
            Value alloc = builder.buildAlloca(i32, Option.of(paramNames.get(index)));
            builder.buildStore(alloc, param);
            addSymbol(paramNames.get(index), alloc);
            index++;
        }

        visitBlock(ctx.block());

        if (returnType.isVoidType()) {
            builder.buildReturn(Option.empty());
        }

        leaveScope();
        currentFunction = null;
        currentReturnType = i32;

        return func;
    }

    private int evaluateConstExp(SysYParser.ConstExpContext ctx) {
        Value result = visit(ctx.exp());
        return extractIntegerValue(result);
    }

    private int extractIntegerValue(Value value) {
        if (value instanceof ConstantInt) {
            return (int) ((ConstantInt) value).getSignExtendedValue();
        }
        throw new RuntimeException("Expected constant integer value");
    }

    @Override
    public Value visitVarDef(SysYParser.VarDefContext ctx) {
        String name = ctx.IDENT().getText();
        List<Integer> dimensions = new ArrayList<>();

        for (var exp : ctx.constExp()) {
            dimensions.add(evaluateConstExp(exp));
        }

        Type baseType = i32;
        for (int i = dimensions.size() - 1; i >= 0; i--) {
            baseType = context.getArrayType(baseType, dimensions.get(i)).unwrap();
        }

        if (currentFunction == null) {
            GlobalVariable gvar = module.addGlobalVariable(name, baseType, Option.empty()).unwrap();
            if (ctx.initVal() != null) {
                Value init = visit(ctx.initVal());
                if (init instanceof Constant) {
                    gvar.setInitializer((Constant) init);
                } else {
                    throw new RuntimeException("Global initializer must be constant");
                }
            }
            addSymbol(name, gvar);
        } else {
            Value alloc = builder.buildAlloca(baseType, Option.of(name));
            if (ctx.initVal() != null) {
                Value init = visit(ctx.initVal());
                storeAggregate(alloc, init, baseType);
            }
            addSymbol(name, alloc);
        }
        return null;
    }

    @Override
    public Value visitConstDef(SysYParser.ConstDefContext ctx) {
        String name = ctx.IDENT().getText();
        List<Integer> dimensions = new ArrayList<>();

        for (var exp : ctx.constExp()) {
            dimensions.add(evaluateConstExp(exp));
        }

        Type baseType = i32;
        for (int i = dimensions.size() - 1; i >= 0; i--) {
            baseType = context.getArrayType(baseType, dimensions.get(i)).unwrap();
        }

        if (currentFunction == null) {
            GlobalVariable gvar = module.addGlobalVariable(name, baseType, Option.empty()).unwrap();
            Value init = visit(ctx.constInitVal());
            if (init instanceof Constant) {
                gvar.setInitializer((Constant) init);
            }
            addSymbol(name, gvar);
            constantTable.peek().put(name, init);
        } else {
            Value alloc = builder.buildAlloca(baseType, Option.of(name));
            Value init = visit(ctx.constInitVal());
            storeAggregate(alloc, init, baseType);
            constantTable.peek().put(name, init);
            addSymbol(name, alloc);
        }
        return null;
    }

    private ArrayType getArrayType(Type type) {
        if (type.isArrayType()) {
            return (ArrayType) type;
        }
        throw new RuntimeException("Expected array type");
    }

    private void storeAggregate(Value ptr, Value value, Type targetType) {
        if (targetType.isArrayType()) {
            ArrayType arrayType = getArrayType(targetType);
            Type elementType = arrayType.getElementType();
            for (int i = 0; i < arrayType.getElementCount(); i++) {
                Value elementPtr = builder.buildGetElementPtr(
                        ptr,
                        new Value[]{zero, i32.getConstant(i, false)},
                        Option.of("gep"),
                        true
                );
                Value elementVal = builder.buildExtractValue(value, i, Option.of("extract"));
                storeAggregate(elementPtr, elementVal, elementType);
            }
        } else {
            builder.buildStore(ptr, value);
        }
    }

    @Override
    public Value visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.RETURN() != null) {
            Value retVal = ctx.exp() != null ? visit(ctx.exp()) : null;
            builder.buildReturn(Option.of(retVal));
        } else if (ctx.IF() != null) {
            handleIfStmt(ctx);
        } else if (ctx.WHILE() != null) {
            handleWhileStmt(ctx);
        } else if (ctx.ASSIGN() != null) {
            Value lhs = visit(ctx.lVal());
            Value rhs = visit(ctx.exp());
            builder.buildStore(lhs, rhs);
        } else if (ctx.BREAK() != null) {
            builder.buildBranch(breakTargets.peek());
            BasicBlock unreachable = context.newBasicBlock("unreachable");
            builder.positionAfter(unreachable);
        } else if (ctx.CONTINUE() != null) {
            builder.buildBranch(continueTargets.peek());
            BasicBlock unreachable = context.newBasicBlock("unreachable");
            builder.positionAfter(unreachable);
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
            switch (op) {
                case "<": predicate = IntPredicate.SignedLessThan; break;
                case "<=": predicate = IntPredicate.SignedLessEqual; break;
                case ">": predicate = IntPredicate.SignedGreaterThan; break;
                case ">=": predicate = IntPredicate.SignedGreaterEqual; break;
                case "==": predicate = IntPredicate.Equal; break;
                case "!=": predicate = IntPredicate.NotEqual; break;
                default: throw new RuntimeException("Unknown comparison operator: " + op);
            }
            return builder.buildIntCompare(predicate, lhs, rhs, Option.of("cmp"));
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
        } else if (ctx.NOT() != null) {
             BranchPatchInfo innerInfo = generateBranchPatch(ctx.cond(0));
             return new BranchPatchInfo(innerInfo.falseList, innerInfo.trueList);
        } else {
             Value cmp = visit(ctx);
             if (cmp.getType().getRef().equals(i32.getRef())) {
                 cmp = builder.buildIntCompare(IntPredicate.NotEqual, cmp, zero, Option.of("tobool"));
             }
             BranchInstruction branch = builder.buildConditionalBranch(cmp, placeholder, placeholder);
             List<Pair<BranchInstruction, Integer>> trueList = new ArrayList<>();
             trueList.add(new Pair<>(branch, 0));
             List<Pair<BranchInstruction, Integer>> falseList = new ArrayList<>();
             falseList.add(new Pair<>(branch, 1));
             return new BranchPatchInfo(trueList, falseList);
         }
    }

    private void handleIfStmt(SysYParser.StmtContext ctx) {
        BasicBlock trueBlock = context.newBasicBlock("if.then");
        BasicBlock falseBlock = context.newBasicBlock("if.else");
        BasicBlock exitBlock = context.newBasicBlock("if.end");

        currentFunction.addBasicBlock(trueBlock);
        currentFunction.addBasicBlock(falseBlock);
        currentFunction.addBasicBlock(exitBlock);

        BranchPatchInfo condInfo = generateBranchPatch(ctx.cond());
        backPatch(condInfo.trueList, trueBlock);
        backPatch(condInfo.falseList, falseBlock);

        builder.positionAfter(trueBlock);
        visit(ctx.stmt(0));
        builder.buildBranch(exitBlock);

        if (ctx.ELSE() != null) {
            builder.positionAfter(falseBlock);
            visit(ctx.stmt(1));
            builder.buildBranch(exitBlock);
        } else {
            builder.positionAfter(falseBlock);
            builder.buildBranch(exitBlock);
        }

        builder.positionAfter(exitBlock);
    }

    private void handleWhileStmt(SysYParser.StmtContext ctx) {
        BasicBlock condBlock = context.newBasicBlock("while.cond");
        BasicBlock bodyBlock = context.newBasicBlock("while.body");
        BasicBlock exitBlock = context.newBasicBlock("while.end");

        currentFunction.addBasicBlock(condBlock);
        currentFunction.addBasicBlock(bodyBlock);
        currentFunction.addBasicBlock(exitBlock);

        breakTargets.push(exitBlock);
        continueTargets.push(condBlock);

        builder.buildBranch(condBlock);
        builder.positionAfter(condBlock);

        BranchPatchInfo condInfo = generateBranchPatch(ctx.cond());
        backPatch(condInfo.trueList, bodyBlock);
        backPatch(condInfo.falseList, exitBlock);

        builder.positionAfter(bodyBlock);
        visit(ctx.stmt(0));
        builder.buildBranch(condBlock);

        builder.positionAfter(exitBlock);
        breakTargets.pop();
        continueTargets.pop();
    }

    @Override
    public Value visitExp(SysYParser.ExpContext ctx) {
        if (isConstantExpression(ctx)) {
            return evaluateConstantExpression(ctx);
        } else if (ctx.lVal() != null) {
            Value ptr = visit(ctx.lVal());
            return builder.buildLoad(ptr, Option.of("load"));
        } else if (ctx.unaryOp() != null) {
            Value operand = visit(ctx.exp(0));
            switch (ctx.unaryOp().getText()) {
                case "-": return builder.buildIntSub(
                        i32.getConstant(0, false),
                        operand,
                        WrapSemantics.Unspecified,
                        Option.of("neg"));
                case "!": return builder.buildIntCompare(
                        IntPredicate.Equal,
                        operand,
                        zero,
                        Option.of("not"));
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
                builder.buildCall(function, args.toArray(new Value[0]), Option.empty());
                return null;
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
                case "*": return builder.buildIntMul(lhs, rhs, WrapSemantics.Unspecified, Option.of("mul"));
                case "/": return builder.buildSignedDiv(lhs, rhs, true, Option.of("div"));
                case "%": return builder.buildSignedRem(lhs, rhs, Option.of("rem"));
                case "+": return builder.buildIntAdd(lhs, rhs, WrapSemantics.Unspecified, Option.of("add"));
                case "-": return builder.buildIntSub(lhs, rhs, WrapSemantics.Unspecified,Option.of("sub"));
                default: throw new RuntimeException("Unknown operator: " + op);
            }
        } else if (ctx.number() != null) {
            return visit(ctx.number());
        }
        throw new RuntimeException("Unsupported expression");
    }

    private boolean isConstantExpression(SysYParser.ExpContext ctx) {
        if (ctx.number() != null) return true;
        if (ctx.unaryOp() != null) return isConstantExpression(ctx.exp(0));
        if (ctx.exp(1) != null) {
            return isConstantExpression(ctx.exp(0)) &&
                    isConstantExpression(ctx.exp(1));
        }
        if (ctx.L_PAREN() != null && ctx.IDENT() == null) {
            return isConstantExpression(ctx.exp(0));
        }
        if (ctx.lVal() != null) {
            return constantTable.peek().containsKey(ctx.lVal().getText());
        }
        return false;
    }

    private Value evaluateConstantExpression(SysYParser.ExpContext ctx) {
        if (ctx.number() != null) {
            return parseNumber(ctx.number());
        }

        if (ctx.unaryOp() != null) {
            Value operand = evaluateConstantExpression(ctx.exp(0));
            return evaluateUnaryOp(ctx.unaryOp().getText(), operand);
        }

        if (ctx.exp(1) != null) {
            Value lhs = evaluateConstantExpression(ctx.exp(0));
            Value rhs = evaluateConstantExpression(ctx.exp(1));
            String op = ctx.getChild(1).getText();
            return evaluateBinaryOp(op, lhs, rhs);
        }

        if (ctx.L_PAREN() != null) {
            return evaluateConstantExpression(ctx.exp(0));
        }

        if (ctx.lVal() != null) {
            return constantTable.peek().get(ctx.lVal().getText());
        }

        throw new RuntimeException("Invalid constant expression");
    }

    private Value parseNumber(SysYParser.NumberContext ctx) {
        String text = ctx.INTEGER_CONST().getText();
        try {
            int radix = 10;
            if (text.startsWith("0x") || text.startsWith("0X")) {
                radix = 16;
                text = text.substring(2);
            } else if (text.startsWith("0") && text.length() > 1) {
                radix = 8;
            }

            long value = Long.parseLong(text, radix);

            return context.getInt32Type().getConstant((int)value, false);
        } catch (NumberFormatException e) {
            throw new RuntimeException("Invalid integer constant: " + text);
        }
    }

    private Value evaluateUnaryOp(String op, Value operand) {
        int value = (int) ((ConstantInt)operand).getSignExtendedValue();
        switch (op) {
            case "+": return operand;
            case "-": return context.getInt32Type().getConstant(-value, false);
            case "!": return context.getInt1Type().getConstant(value == 0 ? 1 : 0, false);
            default: throw new RuntimeException("Unknown unary operator: " + op);
        }
    }

    private Value evaluateBinaryOp(String op, Value lhs, Value rhs) {
        int left = (int) ((ConstantInt)lhs).getSignExtendedValue();
        int right = (int) ((ConstantInt)rhs).getSignExtendedValue();

        switch (op) {
            case "*": return context.getInt32Type().getConstant(left * right, false);
            case "/": return context.getInt32Type().getConstant(left / right, false);
            case "%": return context.getInt32Type().getConstant(left % right, false);
            case "+": return context.getInt32Type().getConstant(left + right, false);
            case "-": return context.getInt32Type().getConstant(left - right, false);
            case "<": return context.getInt1Type().getConstant(left < right ? 1 : 0, false);
            case ">": return context.getInt1Type().getConstant(left > right ? 1 : 0, false);
            case "<=": return context.getInt1Type().getConstant(left <= right ? 1 : 0, false);
            case ">=": return context.getInt1Type().getConstant(left >= right ? 1 : 0, false);
            case "==": return context.getInt1Type().getConstant(left == right ? 1 : 0, false);
            case "!=": return context.getInt1Type().getConstant(left != right ? 1 : 0, false);
            case "&&": return context.getInt1Type().getConstant((left != 0 && right != 0) ? 1 : 0, false);
            case "||": return context.getInt1Type().getConstant((left != 0 || right != 0) ? 1 : 0, false);
            default: throw new RuntimeException("Unknown binary operator: " + op);
        }
    }

    @Override
    public Value visitLVal(SysYParser.LValContext ctx) {
        Value base = findSymbol(ctx.IDENT().getText());

        if (ctx.exp().isEmpty()) {
            if (base.getType().isPointerType()) {
                return base;
            }
        }

        List<Value> indices = new ArrayList<>();
        indices.add(zero);

        for (var exp : ctx.exp()) {
            indices.add(visit(exp));
        }

        return builder.buildGetElementPtr(
                base,
                indices.toArray(new Value[0]),
                Option.of("gep"),
                true
        );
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
        module.dump(Option.of(outputFile));
    }
}