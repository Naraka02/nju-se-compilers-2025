public class OutputHelper {
    public static boolean hasError = false;

    public static void printSemanticError(ErrorType errorType, int lineNo, String message) {
        hasError = true;
        System.err.println("Error type " + errorType.ordinal() + " at Line " + lineNo + ": " + message);
    }
}
