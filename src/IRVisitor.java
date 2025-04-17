import org.llvm4j.llvm4j.*;
import org.llvm4j.llvm4j.Module;
import org.llvm4j.llvm4j.Type;
import org.llvm4j.optional.Option;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Stack;


public class IRVisitor extends SysYParserBaseVisitor<Value> {
    private static final Context context = new Context();
    private static final IRBuilder builder = context.newIRBuilder();
    private static final Module mod = context.newModule("module");
    private static final IntegerType i32 = context.getInt32Type();
    private static final ConstantInt zero = i32.getConstant(0, false);

    Function curFunc = null;

    HashMap<String, Value> SymbolTable = new HashMap<>();

    @Override
    public Value visitFuncDef(SysYParser.FuncDefContext ctx) {
        String funcName = ctx.IDENT().getText();
        var func = mod.addFunction(funcName, context.getFunctionType(i32, new Type[] {}, false));
        curFunc = func;
        var entryBlock = context.newBasicBlock(func.getName() + "Entry");
        func.addBasicBlock(entryBlock);
        builder.positionAfter(entryBlock);
        visitBlock(ctx.block());
        curFunc = null;
        return func;
    }

    @Override
    public Value visitVarDef(SysYParser.VarDefContext ctx) {
        String varName = ctx.IDENT().getText();
        if (curFunc == null) {
            var gVar = mod.addGlobalVariable(varName, i32, Option.empty()).unwrap();
            if (ctx.initVal() != null) {
                var initVal = visit(ctx.initVal());
                gVar.setInitializer((Constant) initVal);
            }
        } else {
            var lVar = builder.buildAlloca(i32, Option.of(varName));
            if (ctx.initVal() != null) {
                var initVal = visit(ctx.initVal());
                builder.buildStore(lVar, initVal);
            }
        }
        SymbolTable.put(varName, null);
        return null;
    }

    @Override
    public Value visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.RETURN() != null) {
            if (ctx.exp() != null) {
                var ret = visit(ctx.exp());
                builder.buildReturn(Option.of(ret));
            }
        }
        return null;
    }

    @Override
    public Value visitExp(SysYParser.ExpContext ctx) {
        int expVal = evaluateExpression(tokenize(ctx.getText()));
        return i32.getConstant(expVal, false);
    }

    private List<String> tokenize(String exp) {
        List<String> tokens = new ArrayList<>();
        StringBuilder number = new StringBuilder();
        for (char c : exp.toCharArray()) {
            if (Character.isDigit(c)) {
                number.append(c);
            } else {
                if (number.length() > 0) {
                    tokens.add(number.toString());
                    number.setLength(0);
                }
                if (c == '+' || c == '-' || c == '*' || c == '/') {
                    tokens.add(String.valueOf(c));
                }
            }
        }
        if (number.length() > 0) {
            tokens.add(number.toString());
        }
        return tokens;
    }

    private int evaluateExpression(List<String> tokens) {
        Stack<Integer> values = new Stack<>();
        Stack<String> operators = new Stack<>();

        for (String token : tokens) {
            if (isNumber(token)) {
                values.push(Integer.parseInt(token));
            } else if (isOperator(token)) {
                while (!operators.isEmpty() && precedence(operators.peek()) >= precedence(token)) {
                    int b = values.pop();
                    int a = values.pop();
                    values.push(applyOperator(operators.pop(), a, b));
                }
                operators.push(token);
            }
        }

        while (!operators.isEmpty()) {
            int b = values.pop();
            int a = values.pop();
            values.push(applyOperator(operators.pop(), a, b));
        }

        return values.pop();
    }

    private boolean isNumber(String token) {
        return token.matches("\\d+");
    }

    private boolean isOperator(String token) {
        return "+-*/".contains(token);
    }

    private int precedence(String operator) {
        if (operator.equals("+") || operator.equals("-")) {
            return 1;
        } else if (operator.equals("*") || operator.equals("/") || operator.equals("%")) {
            return 2;
        }
        return 0;
    }

    private int applyOperator(String operator, int a, int b) {
        switch (operator) {
            case "+":
                return a + b;
            case "-":
                return a - b;
            case "*":
                return a * b;
            case "/":
                return a / b;
            default:
                return a % b;
        }
    }

    public void generateIR(File outputFile) {
        mod.dump(Option.of(outputFile));
    }
}
