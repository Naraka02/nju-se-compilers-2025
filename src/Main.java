import java.io.IOException;
import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CharStreams;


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
}
