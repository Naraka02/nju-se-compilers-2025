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

    private Function currentFunction;
    private Type currentReturnType = i32;

    public IRVisitor() {
        enterScope(); // Global scope
    }

    // 作用域管理
    private void enterScope() {
        symbolTable.push(new HashMap<>());
    }

    private void leaveScope() {
        symbolTable.pop();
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

    // 程序入口
    @Override
    public Value visitCompUnit(SysYParser.CompUnitContext ctx) {
        ctx.children.forEach(this::visit);
        return null;
    }

    // 函数定义
    @Override
    public Value visitFuncDef(SysYParser.FuncDefContext ctx) {
        enterScope();

        // 确定返回类型
        Type returnType = ctx.funcType().VOID() != null ?
                context.getVoidType() : i32;
        currentReturnType = returnType;

        // 处理参数
        List<Type> paramTypes = new ArrayList<>();
        List<String> paramNames = new ArrayList<>();
        if (ctx.funcFParams() != null) {
            for (var param : ctx.funcFParams().funcFParam()) {
                paramTypes.add(i32);
                paramNames.add(param.IDENT().getText());
            }
        }

        // 创建函数
        FunctionType funcType = context.getFunctionType(
                returnType,
                paramTypes.toArray(new Type[0]),
                false
        );
        Function func = module.addFunction(ctx.IDENT().getText(), funcType);
        currentFunction = func;

        // 创建基本块
        BasicBlock entry = context.newBasicBlock("entry");
        func.addBasicBlock(entry);
        builder.positionAfter(entry);

        // 分配参数
        int index = 0;
        for (var param : func.getParameters()) {
            Value alloca = builder.buildAlloca(i32, Option.of(paramNames.get(index)));
            builder.buildStore(alloca, param);
            addSymbol(paramNames.get(index), alloca);
            index++;
        }

        // 处理函数体
        visitBlock(ctx.block());

        // 添加隐式返回
        if (returnType.isVoidType()) {
            builder.buildReturn(Option.empty());
        }

        leaveScope();
        currentFunction = null;
        currentReturnType = i32;
        return null;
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

        // 处理数组维度
        for (var exp : ctx.constExp()) {
            dimensions.add(evaluateConstExp(exp));
        }

        // 创建类型
        Type baseType = i32;
        for (int i = dimensions.size() - 1; i >= 0; i--) {
            baseType = context.getArrayType(baseType, dimensions.get(i)).unwrap();
        }

        // 全局变量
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
        }
        // 局部变量
        else {
            Value alloca = builder.buildAlloca(baseType, Option.of(name));
            if (ctx.initVal() != null) {
                Value init = visit(ctx.initVal());
                storeAggregate(alloca, init, baseType);
            }
            addSymbol(name, alloca);
        }
        return null;
    }

    private ArrayType getArrayType(Type type) {
        if (type.isArrayType()) {
            return (ArrayType) type;
        }
        throw new RuntimeException("Expected array type");
    }

    private Value storeAggregate(Value ptr, Value value, Type targetType) {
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
            return null;
        } else {
            return builder.buildStore(ptr, value);
        }
    }

    // 控制流语句
    @Override
    public Value visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.RETURN() != null) {
            Value retVal = ctx.exp() != null ? visit(ctx.exp()) : null;
            if (currentReturnType.isVoidType() && retVal != null) {
                throw new RuntimeException("Void function cannot return value");
            }
            if (!currentReturnType.isVoidType() && retVal == null) {
                throw new RuntimeException("Non-void function must return value");
            }
            builder.buildReturn(Option.of(retVal));
            return null;
        }

        if (ctx.IF() != null) {
            BasicBlock thenBlock = context.newBasicBlock("if.then");
            BasicBlock elseBlock = ctx.ELSE() != null ?
                    context.newBasicBlock("if.else") : null;
            BasicBlock mergeBlock = context.newBasicBlock("if.merge");

            // 条件判断
            Value cond = visit(ctx.cond());
            builder.buildConditionalBranch(cond, thenBlock, elseBlock != null ? elseBlock : mergeBlock);

            // Then 块
            currentFunction.addBasicBlock(thenBlock);
            builder.positionAfter(thenBlock);
            visit(ctx.stmt(0));
            builder.buildBranch(mergeBlock);

            // Else 块
            if (elseBlock != null) {
                currentFunction.addBasicBlock(elseBlock);
                builder.positionAfter(elseBlock);
                visit(ctx.stmt(1));
                builder.buildBranch(mergeBlock);
            }

            // Merge 块
            currentFunction.addBasicBlock(mergeBlock);
            builder.positionAfter(mergeBlock);
        }

        if (ctx.WHILE() != null) {
            BasicBlock condBlock = context.newBasicBlock("while.cond");
            BasicBlock bodyBlock = context.newBasicBlock("while.body");
            BasicBlock exitBlock = context.newBasicBlock("while.exit");

            breakTargets.push(exitBlock);
            continueTargets.push(condBlock);

            // 初始跳转
            builder.buildBranch(condBlock);

            // 条件块
            currentFunction.addBasicBlock(condBlock);
            builder.positionAfter(condBlock);
            Value cond = visit(ctx.cond());
            builder.buildConditionalBranch(cond, bodyBlock, exitBlock);

            // 循环体
            currentFunction.addBasicBlock(bodyBlock);
            builder.positionAfter(bodyBlock);
            visit(ctx.stmt(0));
            builder.buildBranch(condBlock);

            // 退出块
            currentFunction.addBasicBlock(exitBlock);
            builder.positionAfter(exitBlock);

            breakTargets.pop();
            continueTargets.pop();
        }

        return null;
    }

    // 表达式处理
    @Override
    public Value visitExp(SysYParser.ExpContext ctx) {
        if (ctx.lVal() != null) {
            Value ptr = visit(ctx.lVal());
            return builder.buildLoad(ptr, Option.of("load"));
        }

        if (ctx.number() != null) {
            return i32.getConstant(
                    Integer.parseInt(ctx.number().INTEGER_CONST().getText()),
                    false
            );
        }

        if (ctx.unaryOp() != null) {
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
                        i32.getConstant(0, false),
                        Option.of("cond_"));
                default: throw new RuntimeException("Unknown unary operator");
            }
        }

        if (ctx.getChildCount() == 3) { // 二元运算
            Value lhs = visit(ctx.exp(0));
            Value rhs = visit(ctx.exp(1));
            String op = ctx.getChild(1).getText();

            switch (op) {
                case "*": return builder.buildIntMul(lhs, rhs, WrapSemantics.NoUnsigned, Option.of("mul"));
                case "/": return builder.buildSignedDiv(lhs, rhs, true,Option.of("div"));
                case "%": return builder.buildSignedRem(lhs, rhs, Option.of("rem"));
                case "+": return builder.buildIntAdd(lhs, rhs, WrapSemantics.NoUnsigned, Option.of("add"));
                case "-": return builder.buildIntSub(lhs, rhs, WrapSemantics.NoUnsigned,Option.of("sub"));
                case "<": return builder.buildIntCompare(IntPredicate.SignedLessThan, lhs, rhs, Option.of("cmp"));
                case ">": return builder.buildIntCompare(IntPredicate.SignedGreaterThan, lhs, rhs, Option.of("cmp"));
                case "<=": return builder.buildIntCompare(IntPredicate.SignedLessEqual, lhs, rhs, Option.of("cmp"));
                case ">=": return builder.buildIntCompare(IntPredicate.SignedGreaterEqual, lhs, rhs, Option.of("cmp"));
                case "==": return builder.buildIntCompare(IntPredicate.Equal, lhs, rhs, Option.of("cmp"));
                case "!=": return builder.buildIntCompare(IntPredicate.NotEqual, lhs, rhs, Option.of("cmp"));
                case "&&": return builder.buildLogicalAnd(lhs, rhs, Option.of("and"));
                case "||": return builder.buildLogicalOr(lhs, rhs, Option.of("or"));
                default: throw new RuntimeException("Unknown operator: " + op);
            }
        }

        throw new RuntimeException("Unsupported expression");
    }

    // 左值处理（数组访问）
    @Override
    public Value visitLVal(SysYParser.LValContext ctx) {
        Value base = findSymbol(ctx.IDENT().getText());
        List<Value> indices = new ArrayList<>();
        indices.add(zero); // 数组第一个维度从元素类型开始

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
        int value = Integer.parseInt(ctx.INTEGER_CONST().getText());
        return i32.getConstant(value, false);
    }

    // 输出IR
    public void generateIR(File outputFile) {
        module.dump(Option.of(outputFile));
    }
}