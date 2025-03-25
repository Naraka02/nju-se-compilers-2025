import org.antlr.v4.runtime.ParserRuleContext;

import java.util.ArrayList;

public class TypeCheckVisitor extends SysYParserBaseVisitor<Void> {

    private final SymbolTable globalScope = new SymbolTable();
    private SymbolTable curScope = globalScope;

    @Override
    public Void visitConstDecl(SysYParser.ConstDeclContext ctx) {
        for (int i = 0; i < ctx.constDef().size(); i++) {
            visit(ctx.constDef(i));
        }
        return null;
    }

    @Override
    public Void visitConstDef(SysYParser.ConstDefContext ctx) {
        String constName = ctx.IDENT().getText();
        if (curScope.containsInCurrentScope(constName)) {
            OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.IDENT().getSymbol().getLine(), constName);
            return null;
        }

        if (ctx.constExp().isEmpty()) {
            if (ctx.ASSIGN() != null) {
                Type constInitValType = getConstInitValType(ctx.constInitVal());
                if (constInitValType instanceof ArrayType) {
                    OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.ASSIGN().getSymbol().getLine(), "");
                }
                if (constInitValType instanceof FunctionType) {
                    if (((FunctionType) constInitValType).getRetTy() != IntType.getI32()) {
                        OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.ASSIGN().getSymbol().getLine(), "");
                    }
                }
            }
            curScope.put(constName, IntType.getI32());
        } else {
            int dim = ctx.constExp().size();
            Type arrType = IntType.getI32();
            for (int i = dim - 1; i >= 0; i--) {
                visit(ctx.constExp(i));
                int numElements = Integer.parseInt(ctx.constExp(i).getText());
                arrType = new ArrayType(arrType, numElements);
            }
            curScope.put(constName, arrType);
        }

        return null;
    }

    public Type getConstInitValType(SysYParser.ConstInitValContext ctx) {
        if (ctx.getText().contains("{")) {
            return new ArrayType(IntType.getI32(), 0);
        }
        if (ctx.constExp() != null) {
            return getExpType(ctx.constExp().exp());
        }
        return null;
    }

    @Override
    public Void visitVarDecl(SysYParser.VarDeclContext ctx) {
        for (int i = 0; i < ctx.varDef().size(); i++) {
            visit(ctx.varDef(i));
        }
        return null;
    }

    @Override
    public Void visitVarDef(SysYParser.VarDefContext ctx) {
        String varName = ctx.IDENT().getText();
        if (curScope.containsInCurrentScope(varName)) {
            OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.IDENT().getSymbol().getLine(), varName);
            return null;
        }

        if (ctx.constExp().isEmpty()) {
            if (ctx.ASSIGN() != null) {
                Type initValType = getInitValType(ctx.initVal());
                if (!(initValType instanceof IntType)) {
                    OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.ASSIGN().getSymbol().getLine(), "");
                } else {
                    visit(ctx.initVal());
                }
            }
            curScope.put(varName, IntType.getI32());
        } else {
            int dim = ctx.constExp().size();
            Type arrayType = IntType.getI32();
            for (int i = dim - 1; i >= 0; i--) {
                visit(ctx.constExp(i));
                int numElements = Integer.parseInt(ctx.constExp(i).getText());
                arrayType = new ArrayType(arrayType, numElements);
            }
            if (ctx.ASSIGN() != null) {
                getInitValType(ctx.initVal());
            }
            curScope.put(varName, arrayType);
        }

        return null;
    }

    public Type getInitValType(SysYParser.InitValContext ctx) {
        if (ctx.getText().contains("{")) {
            return new ArrayType(IntType.getI32(), 0);
        }
        if (ctx.exp() != null) {
            return getExpType(ctx.exp());
        }
        return null;
    }

    @Override
    public Void visitInitVal(SysYParser.InitValContext ctx) {
        if (ctx.exp() != null) {
            visitExp(ctx.exp());
        }
        return null;
    }

    @Override
    public Void visitFuncDef(SysYParser.FuncDefContext ctx) {
        String funcName = ctx.IDENT().getText();
        if (curScope.find(funcName) != null) {
            OutputHelper.printSemanticError(ErrorType.FUNC_REDEF, ctx.IDENT().getSymbol().getLine(), ctx.IDENT().getText());
            return null;
        }

        Type retType = VoidType.getVoid();
        String typeStr = ctx.getChild(0).getText();
        ArrayList<Type> paramsTyList = new ArrayList<>();

        if (typeStr.equals("int")) {
            retType = IntType.getI32();
        }
        curScope = new SymbolTable(curScope);
        if (ctx.funcFParams() != null) {
            visit(ctx.funcFParams());
            for (int i = 0; i < ctx.funcFParams().funcFParam().size(); i++) {
                Type paramType = curScope.find(ctx.funcFParams().funcFParam(i).IDENT().getText());
                paramsTyList.add(paramType);
            }
        }

        FunctionType functionType = new FunctionType(retType, paramsTyList);
        curScope.parent.put(funcName, functionType);

        visitBlock(ctx.block());
        curScope = curScope.parent;
        return null;
    }

    @Override
    public Void visitFuncType(SysYParser.FuncTypeContext ctx) {
        return null;
    }

    @Override
    public Void visitFuncFParams(SysYParser.FuncFParamsContext ctx) {
        for (int i = 0; i < ctx.funcFParam().size(); i++) {
            visit(ctx.funcFParam(i));
        }
        return null;
    }

    @Override
    public Void visitFuncFParam(SysYParser.FuncFParamContext ctx) {
        String paramName = ctx.IDENT().getText();
        if (curScope.containsInCurrentScope(paramName)) {
            OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.IDENT().getSymbol().getLine(), paramName);
            return null;
        }
        if (ctx.exp().isEmpty()) {
            curScope.put(paramName, IntType.getI32());
        } else {
            int dim = ctx.exp().size();
            Type arrayType = IntType.getI32();
            for (int i = dim - 1; i >= 0; i--) {
                visit(ctx.exp(i));
                int numElements = Integer.parseInt(ctx.exp(i).getText());
                arrayType = new ArrayType(arrayType, numElements);
            }
            arrayType = new ArrayType(arrayType, 0);
            curScope.put(paramName, arrayType);
        }
        return null;
    }

    @Override
    public Void visitBlock(SysYParser.BlockContext ctx) {
        ctx.blockItem().forEach(this::visit);
        return null;
    }

    @Override
    public Void visitBlockItem(SysYParser.BlockItemContext ctx) {
        if (ctx.decl() != null) {
            visit(ctx.decl());
        } else if (ctx.stmt() != null) {
            visit(ctx.stmt());
        }
        return null;
    }

    @Override
    public Void visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.ASSIGN() != null) {
            Type lType = getLValType(ctx.lVal());
            if (lType instanceof FunctionType) {
                OutputHelper.printSemanticError(ErrorType.ASSIGN_TO_FUNC, ctx.ASSIGN().getSymbol().getLine(), ctx.lVal().getText());
                lType = null;
            }
            Type rType = getExpType(ctx.exp());
            if (rType == null || lType == null) {
                return null;
            }
            if (!curScope.isSameType(lType, rType)) {
                OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.ASSIGN().getSymbol().getLine(), "");
            }
            return null;
        } else if (ctx.IF() != null || ctx.WHILE() != null) {
            if (ctx.cond().exp() != null) {
                getExpType(ctx.cond().exp());
            } else {
                visit(ctx.cond());
            }
            if (ctx.stmt(0) != null) {
                visit(ctx.stmt(0));
            }
            if (ctx.stmt(1) != null) {
                visit(ctx.stmt(1));
            }
            return null;
        } else if (ctx.RETURN() != null) {
            Type retType;
            ParserRuleContext funcDefCtx = (ParserRuleContext) ctx.getParent();
            while (!(funcDefCtx instanceof SysYParser.FuncDefContext)) {
                funcDefCtx = funcDefCtx.getParent();
            }
            String funcName = ((SysYParser.FuncDefContext) funcDefCtx).IDENT().getText();
            FunctionType funcType = (FunctionType) curScope.find(funcName);
            if (ctx.exp() != null) {
                retType = getExpType(ctx.exp());
            } else {
                retType = VoidType.getVoid();
            }
            if (!curScope.isSameType(funcType.getRetTy(), retType)) {
                OutputHelper.printSemanticError(ErrorType.RET_MISMATCH, ctx.RETURN().getSymbol().getLine(), "Return type mismatch");
            }
            return null;
        } else if (ctx.exp() != null) {
            getExpType(ctx.exp());
            return null;
        } else if (ctx.block() != null){
            curScope = new SymbolTable(curScope);
            visit(ctx.block());
            curScope = curScope.parent;
            return null;
        } else {
            return null;
        }
    }

    public Type getExpType(SysYParser.ExpContext ctx) {
        Type type = null;
        if (ctx.lVal() != null) {
            type = getLValType(ctx.lVal());
        } else if (ctx.number() != null) {
            return IntType.getI32();
        } else if (ctx.unaryOp() != null) {
            type = getExpType(ctx.exp(0));
            return type;
        } else if (ctx.IDENT() != null) {
            type = curScope.find(ctx.IDENT().getText());
            FunctionType functionType = (FunctionType) type;
            if (ctx.funcRParams() != null) {
                for (int i = 0; i < ctx.funcRParams().param().size(); i++) {
                    Type paramType = getExpType(ctx.funcRParams().param(i).exp());
                    if (i >= functionType.getParamsType().size()) {
                        break;
                    }
                }
            }
            return functionType.getRetTy();
        } else if (ctx.L_PAREN() != null) {
            return getExpType(ctx.exp(0));
        } else if (ctx.exp(1) != null) {
            Type lType = getExpType(ctx.exp(0));
            Type rType = getExpType(ctx.exp(1));
            if (lType == null || rType == null) {
                return null;
            }
            return IntType.getI32();
        }
        return type;
    }

    @Override
    public Void visitExp(SysYParser.ExpContext ctx) {
        Type type = null;
        if (ctx.lVal() != null) {
            type = getLValType(ctx.lVal());
        } else if (ctx.number() != null) {
            return null;
        } else if (ctx.unaryOp() != null) {
            type = getExpType(ctx.exp(0));
            if (!(type instanceof IntType)) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.getStart().getLine(), "");
            }
            return null;
        } else if (ctx.IDENT() != null) {
            type = curScope.find(ctx.IDENT().getText());
            if (type == null) {
                OutputHelper.printSemanticError(ErrorType.FUNC_UNDEF, ctx.IDENT().getSymbol().getLine(), ctx.IDENT().getText());
                return null;
            }
            if (!(type instanceof FunctionType)) {
                OutputHelper.printSemanticError(ErrorType.INVALID_FUNC_CALL, ctx.IDENT().getSymbol().getLine(), ctx.IDENT().getText());
                return null;
            }
            FunctionType functionType = (FunctionType) type;
            if (ctx.funcRParams() == null && !functionType.getParamsType().isEmpty()) {
                OutputHelper.printSemanticError(ErrorType.FUNC_PARAM_MISMATCH, ctx.IDENT().getSymbol().getLine(), ctx.IDENT().getText());
            }
            if (ctx.funcRParams() != null) {
                if (ctx.funcRParams().param().size() != functionType.getParamsType().size()) {
                    OutputHelper.printSemanticError(ErrorType.FUNC_PARAM_MISMATCH, ctx.IDENT().getSymbol().getLine(), ctx.IDENT().getText());
                }
                for (int i = 0; i < ctx.funcRParams().param().size(); i++) {
                    Type paramType = getExpType(ctx.funcRParams().param(i).exp());
                    if (i >= functionType.getParamsType().size()) {
                        break;
                    }
                    if (!curScope.isSameType(paramType, functionType.getParamsType().get(i))) {
                        OutputHelper.printSemanticError(ErrorType.FUNC_PARAM_MISMATCH, ctx.IDENT().getSymbol().getLine(), ctx.IDENT().getText());
                    }
                }
            }
            return null;
        } else if (ctx.L_PAREN() != null) {
            return visitExp(ctx.exp(0));
        } else if (ctx.exp(1) != null) {
            Type lType = getExpType(ctx.exp(0));
            if (lType != IntType.getI32() && lType != null) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.getStart().getLine(), "");
                return null;
            }
            Type rType = getExpType(ctx.exp(1));
            if (lType == null || rType == null) {
                return null;
            }
            if (rType != IntType.getI32()) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.getStart().getLine(), "");
                return null;
            }
            return null;
        }
        return null;
    }

    @Override
    public Void visitCond(SysYParser.CondContext ctx) {
        if (ctx.exp() != null) {
            Type type = getExpType(ctx.exp());
            if (type != IntType.getI32() ) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.getStart().getLine(), "");
                return null;
            }
        } else {
            visit(ctx.cond(0));
            visit(ctx.cond(1));
        }
        return null;
    }

    public Type getLValType(SysYParser.LValContext ctx) {
        Type type = curScope.find(ctx.getText());
        if (type == null) {
            OutputHelper.printSemanticError(ErrorType.VAR_UNDEF, ctx.getStart().getLine(), ctx.getText());
            return null;
        }
        if (type instanceof IntType && ctx.getText().contains("[")) {
            OutputHelper.printSemanticError(ErrorType.INVALID_ARRAY, ctx.getStart().getLine(), ctx.getText());
        }
        for (int i = 0; i < ctx.exp().size(); i++) {
            getExpType(ctx.exp(i));
        }
        return type;
    }

    @Override
    public Void visitFuncRParams(SysYParser.FuncRParamsContext ctx) {
        for (int i = 0; i < ctx.param().size(); i++) {
            visit(ctx.param(i));
        }
        return null;
    }

    @Override
    public Void visitParam(SysYParser.ParamContext ctx) {
        visit(ctx.exp());
        return null;
    }

    @Override
    public Void visitConstExp(SysYParser.ConstExpContext ctx) {
        visit(ctx.exp());
        return null;
    }
}