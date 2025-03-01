import java.io.IOException;
import java.util.List;

import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CharStreams;
import org.antlr.v4.runtime.Token;

public class Main {
  public static void main(String[] args) throws IOException {
    if (args.length < 1) {
      System.err.println("input path is required");
    }
    String source = args[0];
    CharStream input = CharStreams.fromFileName(source);
    SysYLexer sysYLexer = new SysYLexer(input);
    LexerErrorListener lexerErrorListener = new LexerErrorListener();
    sysYLexer.removeErrorListeners();
    sysYLexer.addErrorListener(lexerErrorListener);

    List<? extends Token> tokens = sysYLexer.getAllTokens();
    for (Token token : tokens) {
        System.out.println(token.getType() + " " + token.getText());
    }
  }
}
