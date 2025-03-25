import org.antlr.v4.runtime.*;
import org.antlr.v4.runtime.tree.*;
import java.util.*;

class Type {
    TypeCheckVisitor.SymbolType type;
    int dimensions;

    Type(TypeCheckVisitor.SymbolType type, int dimensions) {
        this.type = type;
        this.dimensions = dimensions;
    }
}

public class TypeCheckVisitor extends SysYParserBaseVisitor<Type> {
    private final List<String> errors = new ArrayList<>();
    private final Stack<Scope> scopes = new Stack<>();
    private FunctionSymbol currentFunction = null;

    // 符号类型定义
    enum SymbolType { INT, ARRAY, FUNCTION }

    static class Symbol {
        public SymbolType returnType;
        String name;
        SymbolType type;
        int dimensions;
        List<ParamType> params; // 函数参数

        Symbol(String name, SymbolType type, int dimensions) {
            this(name, type, dimensions, null);
        }

        Symbol(String name, SymbolType type, int dimensions, List<ParamType> params) {
            this.name = name;
            this.type = type;
            this.dimensions = dimensions;
            this.params = params;
        }
    }

    static class ParamType {
        SymbolType type;
        int dimensions;

        ParamType(SymbolType type, int dimensions) {
            this.type = type;
            this.dimensions = dimensions;
        }
    }

    static class Scope {
        Map<String, Symbol> symbols = new HashMap<>();
        Scope parent;

        Scope(Scope parent) {
            this.parent = parent;
        }

        boolean add(Symbol symbol) {
            if (symbols.containsKey(symbol.name)) return false;
            symbols.put(symbol.name, symbol);
            return true;
        }

        Symbol find(String name) {
            for (Scope s = this; s != null; s = s.parent) {
                Symbol sym = s.symbols.get(name);
                if (sym != null) return sym;
            }
            return null;
        }
    }

    static class FunctionSymbol {
        String name;
        SymbolType returnType;
        List<ParamType> params;

        FunctionSymbol(String name, SymbolType returnType, List<ParamType> params) {
            this.name = name;
            this.returnType = returnType;
            this.params = params;
        }
    }

    public TypeCheckVisitor() {
        scopes.push(new Scope(null)); // 全局作用域
    }

    private void reportError(int errorType, ParserRuleContext ctx) {
        int line = ctx.getStart().getLine();
        errors.add("Error type " + errorType + " at Line " + line);
    }

    // 变量声明处理
    @Override
    public Type visitVarDecl(SysYParser.VarDeclContext ctx) {
        for (SysYParser.VarDefContext varDef : ctx.varDef()) {
            String name = varDef.IDENT().getText();
            int dimensions = varDef.L_BRACKT().size();

            // 检查重复定义
            if (scopes.peek().find(name) != null) {
                reportError(3, varDef);
                continue;
            }

            SymbolType type = dimensions > 0 ? SymbolType.ARRAY : SymbolType.INT;
            scopes.peek().add(new Symbol(name, type, dimensions));
        }
        return visitChildren(ctx);
    }

    // 函数定义处理
    @Override
    public Type visitFuncDef(SysYParser.FuncDefContext ctx) {
        String funcName = ctx.IDENT().getText();
        SymbolType returnType = ctx.funcType().INT() != null ? SymbolType.INT : SymbolType.FUNCTION;

        // 检查函数重定义
        Symbol existing = scopes.get(0).find(funcName);
        if (existing != null && existing.type == SymbolType.FUNCTION) {
            reportError(4, ctx);
            return null;
        }

        // 处理参数
        List<ParamType> params = new ArrayList<>();
        if (ctx.funcFParams() != null) {
            Set<String> paramNames = new HashSet<>();
            for (SysYParser.FuncFParamContext param : ctx.funcFParams().funcFParam()) {
                String paramName = param.IDENT().getText();
                if (!paramNames.add(paramName)) {
                    reportError(3, param);
                    continue;
                }

                int dim = param.L_BRACKT().size();
                params.add(new ParamType(dim > 0 ? SymbolType.ARRAY : SymbolType.INT, dim));
            }
        }

        // 注册函数
        Symbol funcSymbol = new Symbol(funcName, SymbolType.FUNCTION, 0, params);
        scopes.get(0).add(funcSymbol);

        // 进入新作用域
        scopes.push(new Scope(scopes.peek()));

        // 添加参数到当前作用域
        if (ctx.funcFParams() != null) {
            for (SysYParser.FuncFParamContext param : ctx.funcFParams().funcFParam()) {
                int dim = param.L_BRACKT().size();
                Symbol symbol = new Symbol(param.IDENT().getText(),
                        dim > 0 ? SymbolType.ARRAY : SymbolType.INT, dim);
                scopes.peek().add(symbol);
            }
        }

        // 检查函数体
        currentFunction = new FunctionSymbol(funcName, returnType, params);
        visitBlock(ctx.block());
        currentFunction = null;

        scopes.pop(); // 退出作用域
        return null;
    }

    // 赋值语句检查
    @Override
    public Type visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.ASSIGN() != null) {
            Type ltype = visitLVal(ctx.lVal());
            Type rtype = visitExp(ctx.exp());

            // 检查左值有效性
            if (ltype == null || ltype.type == SymbolType.FUNCTION) {
                reportError(11, ctx);
            }

            // 类型匹配检查
            if (ltype != null && rtype != null && !isTypeMatch(ltype, rtype)) {
                reportError(5, ctx);
            }
        }
        return visitChildren(ctx);
    }

    // 函数调用检查
    @Override
    public Type visitExp(SysYParser.ExpContext ctx) {
        if (ctx.IDENT() != null && ctx.L_PAREN() != null) {
            String funcName = ctx.IDENT().getText();
            Symbol funcSymbol = scopes.get(0).find(funcName);

            // 检查函数是否存在
            if (funcSymbol == null || funcSymbol.type != SymbolType.FUNCTION) {
                reportError(2, ctx);
                return new Type(SymbolType.INT, 0);
            }

            // 检查参数
            List<Type> actualParams = new ArrayList<>();
            if (ctx.funcRParams() != null) {
                for (SysYParser.ParamContext param : ctx.funcRParams().param()) {
                    actualParams.add(visitExp(param.exp()));
                }
            }

            // 参数数量检查
            if (actualParams.size() != funcSymbol.params.size()) {
                reportError(8, ctx);
            } else {
                // 参数类型检查
                for (int i = 0; i < actualParams.size(); i++) {
                    ParamType expected = funcSymbol.params.get(i);
                    Type actual = actualParams.get(i);
                    if (actual.type != expected.type ||
                            actual.dimensions != expected.dimensions) {
                        reportError(8, ctx);
                    }
                }
            }
            return new Type(funcSymbol.returnType, 0);
        }
        return visitChildren(ctx);
    }

    // 类型匹配判断
    private boolean isTypeMatch(Type t1, Type t2) {
        return t1.type == t2.type && t1.dimensions == t2.dimensions;
    }
}