import java.io.File;
import java.io.IOException;

import org.antlr.v4.runtime.*;
import org.antlr.v4.runtime.tree.ParseTree;

public class Main {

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

    public static void main(String[] args) throws IOException {
        if (args.length < 2) {
            System.err.println("input path is required");
            return;
        }
        String source = args[0];
        String output = args[1];

        SysYLexer sysYLexer = new SysYLexer(CharStreams.fromFileName(source));
        LexerErrorListener lexerErrorListener = new LexerErrorListener();
        sysYLexer.removeErrorListeners();
        sysYLexer.addErrorListener(lexerErrorListener);

        SysYParser sysYParser = new SysYParser(new CommonTokenStream(sysYLexer));
        ParserErrorListener parserErrorListener = new ParserErrorListener();
        sysYParser.removeErrorListeners();
        sysYParser.addErrorListener(parserErrorListener);

        ParseTree tree = sysYParser.program();
        IRGenerator irGenerator = new IRGenerator();
        irGenerator.visit(tree);
        //irGenerator.generateIR(new File(output));

        IROptimizer optimizer = new IROptimizer();
        optimizer.optimize(irGenerator.getModule());

        AsmGenerator asmGenerator = new AsmGenerator();
        asmGenerator.visitModule(irGenerator.getModule());
        asmGenerator.generateAsm(new File(output));
    }
}