import java.io.IOException;

import org.antlr.v4.runtime.*;
import org.antlr.v4.runtime.tree.ParseTree;

public class Main {
    private final static String[] tokenNames = {
            "CONST", "INT", "VOID", "IF", "ELSE", "WHILE", "BREAK", "CONTINUE", "RETURN",
            "PLUS", "MINUS", "MUL", "DIV", "MOD", "ASSIGN", "EQ", "NEQ", "LT",
            "GT", "LE", "GE", "NOT", "AND", "OR", "L_PAREN", "R_PAREN", "L_BRACE",
            "R_BRACE", "L_BRACKT", "R_BRACKT", "COMMA", "SEMICOLON", "IDENT",
            "INTEGER_CONST", "WS", "LINE_COMMENT", "MULTILINE_COMMENT"
    };

    public static class LexerErrorListener extends BaseErrorListener {
        private final int[] lines = new int[1005];
        private final String[] offendingSymbols = new String[1005];
        private int errorCount = 0;
        public boolean hasError = false;

        public void syntaxError(Recognizer<?, ?> recognizer, Object offendingSymbol, int line, int charPositionInLine, String msg, RecognitionException e) {
            hasError = true;
            lines[errorCount] = line;
            offendingSymbols[errorCount] = msg.substring(msg.indexOf("'") + 1, msg.lastIndexOf("'"));
            errorCount++;
        }

        public void printLexerErrorInformation() {
            for (int i = 0; i < errorCount; i++) {
                System.err.println("Error type A at Line " + lines[i] + ": Mysterious character \"" + offendingSymbols[i] + "\".");
            }
        }
    }

    public static class ParserErrorListener extends BaseErrorListener {
        private final int[] lines = new int[1005];
        private final String[] errorMsg = new String[1005];
        private int errorCount = 0;
        public boolean hasError = false;

        public void syntaxError(Recognizer<?, ?> recognizer, Object offendingSymbol, int line, int charPositionInLine, String msg, RecognitionException e) {
            hasError = true;
            lines[errorCount] = line;
            errorMsg[errorCount] = msg;
            errorCount++;
        }

        public void printParserErrorInformation() {
            for (int i = 0; i < errorCount; i++) {
                System.out.println("Error type B at Line " + lines[i] + ": " + errorMsg[i]);
            }
        }
    }

    public static class Visitor extends SysYParserBaseVisitor<String> {
        private int indentLevel = 0;

        private String indent() {
            return "    ".repeat(indentLevel);
        }

        @Override
        public String visitProgram(SysYParser.ProgramContext ctx) {
            return visit(ctx.compUnit());
        }

        @Override
        public String visitCompUnit(SysYParser.CompUnitContext ctx) {
            StringBuilder builder = new StringBuilder();
            for (ParseTree child : ctx.children) {
                if (child.getText().equals("<EOF>")){
                    continue;
                }
                builder.append(visit(child));
            }
            return builder.toString();
        }

        @Override
        public String visitFuncDef(SysYParser.FuncDefContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append("\n").append(visit(ctx.funcType())).append(" ")
                    .append(ctx.IDENT().getText()).append("(");
            if (ctx.funcFParams() != null) {
                builder.append(visit(ctx.funcFParams()));
            }
            builder.append(") ").append(visit(ctx.block()));
            return builder.toString();
        }

        @Override
        public String visitBlock(SysYParser.BlockContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append("{\n");
            indentLevel++;
            for (SysYParser.BlockItemContext item : ctx.blockItem()) {
                builder.append(indent()).append(visit(item));
            }
            indentLevel--;
            builder.append(indent()).append("}\n");
            return builder.toString();
        }

        @Override
        public String visitStmt(SysYParser.StmtContext ctx) {
            if (ctx.ASSIGN() != null) {
                return visit(ctx.lVal()) + " = " + visit(ctx.exp()) + ";\n";
            } else if (ctx.IF() != null) {
                return formatIfStatement(ctx);
            } else if (ctx.WHILE() != null) {
                return formatWhileStatement(ctx);
            } else if (ctx.RETURN() != null) {
                return "return" + (ctx.exp() != null ? " " + visit(ctx.exp()) : "") + ";\n";
            } else if (ctx.BREAK() != null) {
                return "break;\n";
            } else if (ctx.CONTINUE() != null) {
                return "continue;\n";
            } else if (ctx.exp() != null) {
                return visit(ctx.exp()) + ";\n";
            } else if (ctx.block() != null){
                return visit(ctx.block());
            } else {
                return ";\n";
            }
        }

        private String formatIfStatement(SysYParser.StmtContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append("if (").append(visit(ctx.cond())).append(")");
            if (ctx.stmt(0).block() != null) {
                builder.append(" ").append(visit(ctx.stmt(0)));
            } else {
                indentLevel++;
                builder.append("\n").append(indent()).append(visit(ctx.stmt(0)));
                indentLevel--;
            }
            if (ctx.ELSE() != null) {
                builder.append(indent()).append("else");
                if (ctx.stmt(1).block() != null || ctx.stmt(1).IF() != null) {
                    builder.append(" ").append(visit(ctx.stmt(1)));
                } else {
                    indentLevel++;
                    builder.append("\n").append(indent()).append(visit(ctx.stmt(1)));
                    indentLevel--;
                }
            }
            return builder.toString();
        }

        private String formatWhileStatement(SysYParser.StmtContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append("while (").append(visit(ctx.cond())).append(")");
            if (ctx.stmt(0).block() != null) {
                builder.append(" ").append(visit(ctx.stmt(0)));
            } else {
                indentLevel++;
                builder.append("\n").append(indent()).append(visit(ctx.stmt(0)));
                indentLevel--;
            }
            return builder.toString();
        }

        @Override
        public String visitExp(SysYParser.ExpContext ctx) {
            if (ctx.lVal() != null) {
                return visit(ctx.lVal());
            } else if (ctx.number() != null) {
                return visit(ctx.number());
            } else if (ctx.unaryOp() != null) {
                return visit(ctx.unaryOp()) + visit(ctx.exp(0));
            } else if (ctx.IDENT() != null) {
                if (ctx.funcRParams() != null){
                    return ctx.IDENT().getText() + "(" + visit(ctx.funcRParams()) + ")";
                } else {
                    return ctx.IDENT().getText() + "()";
                }
            } else if (ctx.L_PAREN() != null) {
                return "(" + visit(ctx.exp(0)) + ")";
            } else if (ctx.exp(1) != null) {
                return visit(ctx.exp(0)) + " " +ctx.getChild(1).getText() + " " + visit(ctx.exp(1));
            } else {
                return ctx.getText();
            }
        }

        @Override
        public String visitLVal(SysYParser.LValContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append(ctx.IDENT().getText());
            for (SysYParser.ExpContext exp : ctx.exp()) {
                builder.append("[").append(visit(exp)).append("]");
            }
            return builder.toString();
        }

        @Override
        public String visitNumber(SysYParser.NumberContext ctx) {
            return ctx.INTEGER_CONST().getText();
        }

        @Override
        public String visitUnaryOp(SysYParser.UnaryOpContext ctx) {
            return ctx.getText();
        }

        @Override
        public String visitConstDecl(SysYParser.ConstDeclContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append("const ").append(visit(ctx.bType())).append(" ");
            for (int i = 0; i < ctx.constDef().size(); i++) {
                if (i > 0) {
                    builder.append(", ");
                }
                builder.append(visit(ctx.constDef(i)));
            }
            builder.append(";\n");
            return builder.toString();
        }

        @Override
        public String visitConstDef(SysYParser.ConstDefContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append(ctx.IDENT().getText());
            for (SysYParser.ConstExpContext constExp : ctx.constExp()) {
                builder.append("[").append(visit(constExp)).append("]");
            }
            builder.append(" = ").append(visit(ctx.constInitVal()));
            return builder.toString();
        }

        @Override
        public String visitConstInitVal(SysYParser.ConstInitValContext ctx) {
            if (ctx.constExp() != null) {
                return visit(ctx.constExp());
            } else {
                StringBuilder builder = new StringBuilder();
                builder.append("{");
                for (int i = 0; i < ctx.constInitVal().size(); i++) {
                    if (i > 0) {
                        builder.append(", ");
                    }
                    builder.append(visit(ctx.constInitVal(i)));
                }
                builder.append("}");
                return builder.toString();
            }
        }

        @Override
        public String visitVarDecl(SysYParser.VarDeclContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append(visit(ctx.bType())).append(" ");
            for (int i = 0; i < ctx.varDef().size(); i++) {
                if (i > 0) {
                    builder.append(", ");
                }
                builder.append(visit(ctx.varDef(i)));
            }
            builder.append(";\n");
            return builder.toString();
        }

        @Override
        public String visitVarDef(SysYParser.VarDefContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append(ctx.IDENT().getText());
            for (SysYParser.ConstExpContext constExp : ctx.constExp()) {
                builder.append("[").append(visit(constExp)).append("]");
            }
            if (ctx.initVal() != null) {
                builder.append(" = ").append(visit(ctx.initVal()));
            }
            return builder.toString();
        }

        @Override
        public String visitInitVal(SysYParser.InitValContext ctx) {
            if (ctx.exp() != null) {
                return visit(ctx.exp());
            } else {
                StringBuilder builder = new StringBuilder();
                builder.append("{");
                for (int i = 0; i < ctx.initVal().size(); i++) {
                    if (i > 0) {
                        builder.append(", ");
                    }
                    builder.append(visit(ctx.initVal(i)));
                }
                builder.append("}");
                return builder.toString();
            }
        }

        @Override
        public String visitFuncFParams(SysYParser.FuncFParamsContext ctx) {
            StringBuilder builder = new StringBuilder();
            for (int i = 0; i < ctx.funcFParam().size(); i++) {
                if (i > 0) {
                    builder.append(", ");
                }
                builder.append(visit(ctx.funcFParam(i)));
            }
            return builder.toString();
        }

        @Override
        public String visitFuncFParam(SysYParser.FuncFParamContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append(visit(ctx.bType())).append(" ").append(ctx.IDENT().getText());
            if (ctx.L_BRACKT(0) != null) {
                builder.append("[]");
                for (SysYParser.ExpContext exp : ctx.exp()) {
                    builder.append("[").append(visit(exp)).append("]");
                }
            }
            return builder.toString();
        }

        @Override
        public String visitFuncRParams(SysYParser.FuncRParamsContext ctx) {
            StringBuilder builder = new StringBuilder();
            for (int i = 0; i < ctx.param().size(); i++) {
                if (i > 0) {
                    builder.append(", ");
                }
                builder.append(visit(ctx.param(i)));
            }
            return builder.toString();
        }

        @Override
        public String visitCond(SysYParser.CondContext ctx) {
            if (ctx.exp() != null) {
                return visit(ctx.exp());
            } else {
                return visit(ctx.cond(0)) + " " + ctx.getChild(1).getText() + " " + visit(ctx.cond(1));
            }
        }

        @Override
        public String visitConstExp(SysYParser.ConstExpContext ctx) {
            return visit(ctx.exp());
        }

        @Override
        public String visitBType(SysYParser.BTypeContext ctx) {
            return ctx.getText();
        }

        @Override
        public String visitFuncType(SysYParser.FuncTypeContext ctx) {
            return ctx.getText();
        }

        @Override
        public String visitParam(SysYParser.ParamContext ctx) {
            return visit(ctx.exp());
        }
    }


    public static void main(String[] args) throws IOException {
        if (args.length < 1) {
            System.err.println("input path is required");
            return;
        }
        String source = args[0];
        CharStream input = CharStreams.fromFileName(source);
        SysYLexer sysYLexer = new SysYLexer(input);
        LexerErrorListener lexerErrorListener = new LexerErrorListener();
        sysYLexer.removeErrorListeners();
        sysYLexer.addErrorListener(lexerErrorListener);

        SysYParser sysYParser = new SysYParser(new CommonTokenStream(sysYLexer));
        ParserErrorListener parserErrorListener = new ParserErrorListener();
        sysYParser.removeErrorListeners();
        sysYParser.addErrorListener(parserErrorListener);

        ParseTree tree = sysYParser.program();
        Visitor visitor = new Visitor();

        if (parserErrorListener.hasError) {
            parserErrorListener.printParserErrorInformation();
        } else {
            String formattedCode = visitor.visit(tree).trim();
            System.out.println(formattedCode);
        }
    }
}