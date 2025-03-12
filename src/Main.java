import java.io.IOException;
import java.util.Arrays;

import org.antlr.v4.runtime.*;
import org.antlr.v4.runtime.tree.ParseTree;
import org.antlr.v4.runtime.tree.RuleNode;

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

    public static class Visitor extends SysYParserBaseVisitor<Void> {
        @Override
        public Void visitChildren(RuleNode node) {
            System.err.println(node.getRuleContext().getText());
            return super.visitChildren(node);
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
            for (String ruleName : ruleNames) {
                System.out.println(ruleName);
            }
        }
    }
}