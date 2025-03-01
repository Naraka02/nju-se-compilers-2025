import java.io.IOException;
import java.util.List;

import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CharStreams;
import org.antlr.v4.runtime.Token;

public class Main {
    private final static String[] tokenNames = {
            "CONST", "INT", "VOID", "IF", "ELSE", "WHILE", "BREAK", "CONTINUE", "RETURN",
            "PLUS", "MINUS", "MUL", "DIV", "MOD", "ASSIGN", "EQ", "NEQ", "LT",
            "GT", "LE", "GE", "NOT", "AND", "OR", "L_PAREN", "R_PAREN", "L_BRACE",
            "R_BRACE", "L_BRACKT", "R_BRACKT", "COMMA", "SEMICOLON", "IDENT",
            "INTEGER_CONST", "WS", "LINE_COMMENT", "MULTILINE_COMMENT"
    };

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

        List<? extends Token> tokens = sysYLexer.getAllTokens();
        for (Token token : tokens) {
            if (token.getType() == SysYLexer.WS ||
                    token.getType() == SysYLexer.LINE_COMMENT ||
                    token.getType() == SysYLexer.MULTILINE_COMMENT) {
                continue;
            }
            String tokenName = tokenNames[token.getType() - 1];
            String tokenText = token.getText();
            if (token.getType() == SysYLexer.INTEGER_CONST) {
                if (tokenText.startsWith("0x") || tokenText.startsWith("0X")) {
                    tokenText = String.valueOf(Integer.parseInt(tokenText.substring(2), 10));
                } else if (tokenText.length() > 1 && tokenText.startsWith("0")) {
                    tokenText = String.valueOf(Integer.parseInt(tokenText, 10));
                }
            }
            int line = token.getLine();
            System.out.println(tokenName + " " + tokenText + " at Line " + line + ".");
        }
    }
}