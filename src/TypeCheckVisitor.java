import java.util.ArrayList;

public class TypeCheckVisitor extends SysYParserBaseVisitor<Void> {

    private SymbolTable curScope = new SymbolTable();

    @Override
    public Void visitProgram(SysYParser.ProgramContext ctx) {
        visitChildren(ctx);
        return null;
    }

    @Override
    public Void visitCompUnit(SysYParser.CompUnitContext ctx) {
        visitChildren(ctx);
        return null;
    }

    @Override
    public Void visitDecl(SysYParser.DeclContext ctx) {
        visitChildren(ctx);
        return null;
    }

    @Override
    public Void visitConstDecl(SysYParser.ConstDeclContext ctx) {
        for (int i = 0; i < ctx.constDef().size(); i++) {
            visit(ctx.constDef(i));
        }
        return null;
    }

    @Override
    public Void visitBType(SysYParser.BTypeContext ctx) {
        return null;
    }

    @Override
    public Void visitConstDef(SysYParser.ConstDefContext ctx) {
        String constName = ctx.IDENT().getText();
        if (curScope.containsInCurrentScope(constName)) {
            OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.IDENT().getSymbol().getLine(), "Redefined constant: " + constName);
            return null;
        }

        if (ctx.constExp().isEmpty()) {
            if (ctx.ASSIGN() != null) {
                visitConstInitVal(ctx.constInitVal());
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

    @Override
    public Void visitConstInitVal(SysYParser.ConstInitValContext ctx) {
        if (ctx.constExp() != null) {
            visit(ctx.constExp());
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
            OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.IDENT().getSymbol().getLine(), "Redefined variable: " + varName);
            return null;
        }

        if (ctx.constExp().isEmpty()) {
            if (ctx.ASSIGN() != null) {
                visitInitVal(ctx.initVal());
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
            curScope.put(varName, arrayType);
        }

        return null;
    }

    @Override
    public Void visitInitVal(SysYParser.InitValContext ctx) {
        if (ctx.exp() != null) {
            visit(ctx.exp());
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
        if (ctx.funcFParams() != null) {
            visit(ctx.funcFParams());
            for (int i = 0; i < ctx.funcFParams().funcFParam().size(); i++) {
                Type paramType = curScope.find(ctx.funcFParams().funcFParam(i).IDENT().getText());
                paramsTyList.add(paramType);
            }
        }

        FunctionType functionType = new FunctionType(retType, paramsTyList);
        curScope.put(funcName, functionType);

        visit(ctx.block());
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
        return null;
    }

    @Override
    public Void visitBlock(SysYParser.BlockContext ctx) {
        SymbolTable blockScope = new SymbolTable(curScope);
        curScope = blockScope;
        ctx.blockItem().forEach(this::visit);
        curScope = curScope.parent;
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
        visitChildren(ctx);
        return null;
    }

    @Override
    public Void visitExp(SysYParser.ExpContext ctx) {
        visitChildren(ctx);
        return null;
    }

    @Override
    public Void visitCond(SysYParser.CondContext ctx) {
        visitChildren(ctx);
        return null;
    }

    @Override
    public Void visitLVal(SysYParser.LValContext ctx) {
        String varName = ctx.IDENT().getText();
        Type type = curScope.find(varName);

        return null;
    }

    @Override
    public Void visitNumber(SysYParser.NumberContext ctx) {
        return null;
    }

    @Override
    public Void visitUnaryOp(SysYParser.UnaryOpContext ctx) {
        return null;
    }

    @Override
    public Void visitFuncRParams(SysYParser.FuncRParamsContext ctx) {
        return null;
    }

    @Override
    public Void visitParam(SysYParser.ParamContext ctx) {
        return null;
    }

    @Override
    public Void visitConstExp(SysYParser.ConstExpContext ctx) {
        return null;
    }
}