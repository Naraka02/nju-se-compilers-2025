
public class TypeCheckVisitor extends SysYParserBaseVisitor<Type> {
    SymbolTable globalScope = new SymbolTable(null);
    SymbolTable curScope = globalScope;
    FuncType curFuncType = null;

    @Override
    public Type visitFuncDef(SysYParser.FuncDefContext ctx) {
        String funcName = ctx.IDENT().getText();
        if (curScope.find(funcName) != null) {
            OutputHelper.printSemanticError(ErrorType.FUNC_REDEF, ctx.IDENT().getSymbol().getLine(),
                    ctx.IDENT().getText());
            return null;
        }

        Type retType = VoidType.getVoidType();
        String typeStr = ctx.getChild(0).getText();
        if (typeStr.equals("int"))
            retType = IntType.getI32();

        Type[] paramsTypeList = new Type[0];
        curScope = new SymbolTable(curScope);
        if (ctx.funcFParams() != null) {
            paramsTypeList = new Type[ctx.funcFParams().funcFParam().size()];
            for (int i = 0; i < ctx.funcFParams().funcFParam().size(); i++) {
                Type funcFParamType = visit(ctx.funcFParams().funcFParam(i));
                String funcFParamName = ctx.funcFParams().funcFParam(i).IDENT().getText();
                if (curScope.inCurrentScope(funcFParamName)) {
                    OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.funcFParams().funcFParam(i).IDENT().getSymbol().getLine(),
                            ctx.funcFParams().funcFParam(i).IDENT().getText());
                    continue;
                }
                paramsTypeList[i] = funcFParamType;
                curScope.put(funcFParamName, funcFParamType);
            }
        }

        FuncType funcType = new FuncType(retType, paramsTypeList);
        curScope.parent.put(funcName, funcType);

        curFuncType = funcType;
        visit(ctx.block());
        curScope = curScope.parent;
        curFuncType = null;
        return funcType;
    }

    @Override
    public Type visitFuncFParam(SysYParser.FuncFParamContext ctx) {
        Type type = IntType.getI32();
        if (!ctx.getText().contains("[")) {
            return type;
        }
        int dim = ctx.exp().size() + 1;
        for (int i = 0; i < ctx.exp().size(); i++) {
            visit(ctx.exp(i));
        }
        return getNDimArrayType(dim);
    }

    @Override
    public Type visitVarDef(SysYParser.VarDefContext ctx) {
        String varName = ctx.IDENT().getText();
        if (curScope.inCurrentScope(varName)) {
            OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.IDENT().getSymbol().getLine(), varName);
            return null;
        }

        if (ctx.constExp().isEmpty()) {
            if (ctx.ASSIGN() != null) {
                visit(ctx.initVal());
                System.out.println(ctx.initVal().getText());
                System.out.println(visit(ctx.initVal()));
                Type assignType = ctx.initVal().getText().contains("{") ? new ArrayType(IntType.getI32(), 0) : IntType.getI32();
                if (assignType instanceof ArrayType) {
                    OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.IDENT().getSymbol().getLine(), varName);
                    return null;
                }
            }
            curScope.put(varName, IntType.getI32());
            return IntType.getI32();
        } else {
            int dim = ctx.constExp().size();
            for (int i = 0; i < dim; i++) {
                visit(ctx.constExp(i));
            }
            if (ctx.ASSIGN() != null) {
                visit(ctx.initVal());
                Type assignType = ctx.initVal().getText().contains("{") ? new ArrayType(IntType.getI32(), 0) : IntType.getI32();
                if (assignType instanceof IntType) {
                    OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.IDENT().getSymbol().getLine(), varName);
                    return null;
                }
            }
            Type arrType = getNDimArrayType(dim);
            curScope.put(varName, arrType);
            return arrType;
        }
    }

    @Override
    public Type visitInitVal(SysYParser.InitValContext ctx) {
        Type type = null;
        if (ctx.exp() != null) {
            type = visit(ctx.exp());
        } else {
            for (int i = 0; i < ctx.initVal().size(); i++) {
                type = visit(ctx.initVal(i));
                visit(ctx.initVal(i));
            }
        }
        return type;
    }

    @Override
    public Type visitConstDef(SysYParser.ConstDefContext ctx) {
        String varName = ctx.IDENT().getText();
        if (curScope.inCurrentScope(varName)) {
            OutputHelper.printSemanticError(ErrorType.VAR_REDEF, ctx.IDENT().getSymbol().getLine(), varName);
            return null;
        }

        if (ctx.constExp().isEmpty()) {
            if (ctx.ASSIGN() != null) {
                visitConstInitVal(ctx.constInitVal());
                Type assignType = ctx.constInitVal().getText().contains("{") ? new ArrayType(IntType.getI32(), 0) : IntType.getI32();
                if (assignType instanceof ArrayType) {
                    OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.IDENT().getSymbol().getLine(), varName);
                    return null;
                }
            }
            curScope.put(varName, IntType.getI32());
            return IntType.getI32();
        } else {
            int dim = ctx.constExp().size();
            for (int i = 0; i < dim; i++) {
                visit(ctx.constExp(i));
            }
            if (ctx.ASSIGN() != null) {
                visitConstInitVal(ctx.constInitVal());
                Type assignType = ctx.constInitVal().getText().contains("{") ? new ArrayType(IntType.getI32(), 0) : IntType.getI32();
                if (assignType instanceof IntType) {
                    OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.IDENT().getSymbol().getLine(), varName);
                    return null;
                }
            }
            Type arrType = getNDimArrayType(dim);
            curScope.put(varName, arrType);
            return arrType;
        }
    }

    @Override
    public Type visitConstInitVal(SysYParser.ConstInitValContext ctx) {
        if (ctx.constExp() != null) {
            return visit(ctx.constExp());
        } else {
            for (int i = 0; i < ctx.constInitVal().size(); i++) {
                visit(ctx.constInitVal(i));
            }
        }
        return null;
    }

    @Override
    public Type visitExp(SysYParser.ExpContext ctx) {
        if (ctx.lVal() != null) {
            return visit(ctx.lVal());
        } else if (ctx.unaryOp() != null) {
            Type type = visit(ctx.exp(0));
            if (type instanceof ArrayType || type instanceof FuncType) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.unaryOp().getStart().getLine(), "");
                return null;
            }
            return type;
        } else if (ctx.IDENT() != null) {
            String funcName = ctx.IDENT().getText();
            Type funcType = curScope.find(funcName);
            if (funcType == null) {
                OutputHelper.printSemanticError(ErrorType.FUNC_UNDEF, ctx.IDENT().getSymbol().getLine(), funcName);
                return null;
            }
            if (!(funcType instanceof FuncType)) {
                OutputHelper.printSemanticError(ErrorType.INVALID_FUNC_CALL, ctx.IDENT().getSymbol().getLine(), funcName);
                return null;
            }
            if (ctx.funcRParams() == null && ((FuncType) funcType).paramTypes.length != 0) {
                OutputHelper.printSemanticError(ErrorType.FUNC_PARAM_MISMATCH, ctx.IDENT().getSymbol().getLine(), funcName);
                return null;
            }
            if (ctx.funcRParams() != null) {
                if (ctx.funcRParams().param().size() != ((FuncType) funcType).paramTypes.length) {
                    OutputHelper.printSemanticError(ErrorType.FUNC_PARAM_MISMATCH, ctx.IDENT().getSymbol().getLine(), funcName);
                    return null;
                }
                for (int i = 0; i < ctx.funcRParams().param().size(); i++) {
                    Type paramType = visit(ctx.funcRParams().param(i));
                    if (paramType == null) {
                        return null;
                    }
                    if (!paramType.isSameType(((FuncType) funcType).paramTypes[i])) {
                        OutputHelper.printSemanticError(ErrorType.FUNC_PARAM_MISMATCH, ctx.IDENT().getSymbol().getLine(), funcName);
                        return null;
                    }
                }
            }
            return ((FuncType) funcType).returnType;
        } else if (ctx.L_PAREN() != null) {
            return visit(ctx.exp(0));
        } else if (ctx.exp(1) != null) {
            Type leftType = visit(ctx.exp(0));
            if (leftType instanceof ArrayType || leftType instanceof FuncType) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.exp(0).getStart().getLine(), "");
                return null;
            }
            if (leftType == null) {
                return null;
            }
            Type rightType = visit(ctx.exp(1));
            if (rightType instanceof ArrayType || rightType instanceof FuncType) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.exp(1).getStart().getLine(), "");
                return null;
            }
            if (rightType == null) {
                return null;
            }
            System.out.println(leftType);
            System.out.println(rightType);
            if (!leftType.isSameType(rightType)) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.exp(0).getStart().getLine(), "");
            }
            return leftType;
        } else {
            return IntType.getI32();
        }
    }

    @Override
    public Type visitLVal(SysYParser.LValContext ctx) {
        String varName = ctx.IDENT().getText();
        Type varType = curScope.find(varName);
        if (varType == null) {
            OutputHelper.printSemanticError(ErrorType.VAR_UNDEF, ctx.IDENT().getSymbol().getLine(), varName);
            return null;
        }
        int dim = ctx.exp().size();
        for (int i = 0; i < dim; i++) {
            visit(ctx.exp(i));
            if (!(varType instanceof ArrayType)) {
                OutputHelper.printSemanticError(ErrorType.INVALID_ARRAY, ctx.IDENT().getSymbol().getLine(), varName);
                return null;
            }
            varType = ((ArrayType) varType).baseType;
        }
        return varType;
    }

    @Override
    public Type visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.ASSIGN() != null) {
            Type leftType = visit(ctx.lVal());
            Type rightType = visit(ctx.exp());
            if (leftType == null || rightType == null) {
                return null;
            }
            if (leftType instanceof FuncType) {
                OutputHelper.printSemanticError(ErrorType.ASSIGN_TO_FUNC, ctx.ASSIGN().getSymbol().getLine(), "");
                return null;
            }
            if (!leftType.isSameType(rightType)) {
                OutputHelper.printSemanticError(ErrorType.ASSIGN_MISMATCH, ctx.ASSIGN().getSymbol().getLine(), "");
            }
        } else if (ctx.IF() != null) {
            visit(ctx.cond());
            visit(ctx.stmt(0));
            if (ctx.stmt(1) != null) {
                visit(ctx.stmt(1));
            }
        } else if (ctx.WHILE() != null) {
            visit(ctx.cond());
            visit(ctx.stmt(0));
        } else if (ctx.RETURN() != null) {
            Type retType = (ctx.exp() == null) ? new VoidType() : visit(ctx.exp());
            if (retType == null) {
                return null;
            }
            if (!curFuncType.returnType.isSameType(retType)) {
                OutputHelper.printSemanticError(ErrorType.RET_MISMATCH, ctx.RETURN().getSymbol().getLine(), "");
            }
        } else if (ctx.exp() != null) {
            visit(ctx.exp());
        } else if (ctx.block() != null){
            curScope = new SymbolTable(curScope);
            visit(ctx.block());
            curScope = curScope.parent;
        }
        return null;
    }

    @Override
    public Type visitCond(SysYParser.CondContext ctx) {
        if (ctx.exp() != null) {
            Type type = visit(ctx.exp());
            if (type instanceof ArrayType || type instanceof FuncType) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.exp().getStart().getLine(), "");
            }
        } else {
            Type leftType = visit(ctx.cond(0));
            Type rightType = visit(ctx.cond(1));
            if (leftType instanceof ArrayType || leftType instanceof FuncType) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.cond(0).getStart().getLine(), "");
            }
            if (rightType instanceof ArrayType || rightType instanceof FuncType) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.cond(1).getStart().getLine(), "");
            }
            if (!leftType.isSameType(rightType)) {
                OutputHelper.printSemanticError(ErrorType.OP_MISMATCH, ctx.cond(0).getStart().getLine(), "");
            }
        }
        return IntType.getI32();
    }

    private Type getNDimArrayType(int dim) {
        Type baseType = IntType.getI32();
        for (int i = 0; i < dim; i++) {
            baseType = new ArrayType(baseType, 0);
        }
        return baseType;
    }
}