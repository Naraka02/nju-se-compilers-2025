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
                System.err.println("Error type B at Line " + lines[i] + ": " + errorMsg[i] + ".");
            }
        }
    }

    public static class Visitor extends SysYParserBaseVisitor<String> {
        private int indentLevel = 0;

        private String ident() {
            return "    ".repeat(indentLevel);
        }

        @Override
        public String visitProgram(SysYParser.ProgramContext ctx) {
            StringBuilder builder = new StringBuilder();
            for (SysYParser.CompUnitContext compUnit : ctx.compUnit()) {
                builder.append(visit(compUnit)).append("\n");
            }
            return builder.toString();
        }

        @Override
        public String visitCompUnit(SysYParser.CompUnitContext ctx) {
            StringBuilder builder = new StringBuilder();
            for (ParseTree child : ctx.children) {
                builder.append(visit(child));
            }
            return builder.toString();
        }

        @Override
        public String visitFuncDef(SysYParser.FuncDefContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append(visit(ctx.funcType())).append(" ")
                    .append(ctx.IDENT().getText()).append("(");
            if (ctx.funcFParams() != null) {
                builder.append(visit(ctx.funcFParams()));
            }
            builder.append(") ").append(visit(ctx.block())).append("\n");
            return builder.toString();
        }

        @Override
        public String visitBlock(SysYParser.BlockContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append("{\n");
            indentLevel++;
            for (SysYParser.BlockItemContext item : ctx.blockItem()) {
                builder.append(indent()).append(visit(item)).append("\n");
            }
            indentLevel--;
            builder.append(indent()).append("}");
            return builder.toString();
        }

        @Override
        public String visitStmt(SysYParser.StmtContext ctx) {
            if (ctx.ASSIGN() != null) {
                return visit(ctx.lVal()) + " = " + visit(ctx.exp()) + ";";
            } else if (ctx.IF() != null) {
                return formatIfStatement(ctx);
            } else if (ctx.WHILE() != null) {
                return formatWhileStatement(ctx);
            } else if (ctx.RETURN() != null) {
                return "return " + (ctx.exp() != null ? visit(ctx.exp()) : "") + ";";
            } else if (ctx.BREAK() != null) {
                return "break;";
            } else if (ctx.CONTINUE() != null) {
                return "continue;";
            } else if (ctx.exp() != null) {
                return visit(ctx.exp()) + ";";
            } else {
                return ";";
            }
        }

        private String formatIfStatement(SysYParser.StmtContext ctx) {
            StringBuilder builder = new StringBuilder();
            builder.append("if (").append(visit(ctx.cond())).append(") ")
                    .append(visit(ctx.stmt(0)));
            if (ctx.ELSE() != null) {
                builder.append(" else ").append(visit(ctx.stmt(1)));
            }
            return builder.toString();
        }

        private String formatWhileStatement(SysYParser.StmtContext ctx) {
            return "while (" + visit(ctx.cond()) + ") " + visit(ctx.stmt(0));
        }

        @Override
        public String visitExp(SysYParser.ExpContext ctx) {
            if (ctx.lVal() != null) {
                return visit(ctx.lVal());
            } else if (ctx.number() != null) {
                return visit(ctx.number());
            } else if (ctx.unaryOp() != null) {
                return visit(ctx.unaryOp()) + visit(ctx.exp(0));
            } else if (ctx.getChildCount() == 3) {
                return visit(ctx.exp(0)) + " " + ctx.getChild(1).getText() + " " + visit(ctx.exp(1));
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


    }

    public static void printSysYTokenInformation(Token token) {
        if (token.getType() == SysYLexer.WS ||
            token.getType() == SysYLexer.LINE_COMMENT ||
            token.getType() == SysYLexer.MULTILINE_COMMENT) {
            return;
        }
        String tokenName = tokenNames[token.getType() - 1];
        String tokenText = token.getText();
        if (token.getType() == SysYLexer.INTEGER_CONST) {
            if (tokenText.startsWith("0x") || tokenText.startsWith("0X")) {
                tokenText = String.valueOf(Integer.parseInt(tokenText.substring(2), 16));
            } else if (tokenText.length() > 1 && tokenText.startsWith("0")) {
                tokenText = String.valueOf(Integer.parseInt(tokenText, 8));
            }
        }
        int line = token.getLine();
        System.out.println(tokenName + " " + tokenText + " at Line " + line + ".");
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
        visitor.visit(tree);

        if (parserErrorListener.hasError) {
            parserErrorListener.printParserErrorInformation();
        } else {
            String[] ruleNames = sysYParser.getRuleNames();

        }
    }
}