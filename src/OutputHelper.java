import java.util.HashMap;

public class OutputHelper {
    public static boolean hasError = false;
    private static final int[] errorList = new int[100005];

    public static void printSemanticError(ErrorType errorType, int lineNo, String message) {
        if (errorList[lineNo] != 0 && errorList[lineNo] != errorType.ordinal()) {
            return;
        }
        errorList[lineNo] = errorType.ordinal();
        hasError = true;
        String baseMsg = "Error type " + errorType.ordinal() + " at Line " + lineNo + ": ";
        String detailMsg;
        switch (errorType) {
            case VAR_UNDEF:
                detailMsg = "Undefined variable: " + message;
                break;
            case FUNC_UNDEF:
                detailMsg = "Undefined function: " + message;
                break;
            case VAR_REDEF:
                detailMsg = "Redefined variable: " + message;
                break;
            case FUNC_REDEF:
                detailMsg = "Redefined function: " + message;
                break;
            case ASSIGN_MISMATCH:
                detailMsg = "type.Type mismatched for assignment";
                break;
            case OP_MISMATCH:
                detailMsg = "type.Type mismatched for operands";
                break;
            case RET_MISMATCH:
                detailMsg = "type.Type mismatched for return";
                break;
            case FUNC_PARAM_MISMATCH:
                detailMsg = "Function is not applicable for arguments";
                break;
            case INVALID_ARRAY:
                detailMsg = "Not an array: " + message;
                break;
            case INVALID_FUNC_CALL:
                detailMsg = "Not a function: " + message;
                break;
            case ASSIGN_TO_FUNC:
                detailMsg = "The left-hand side of an assignment must be a variable";
                break;
            default:
                detailMsg = "Invalid error type";
        }
        System.err.println(baseMsg + detailMsg + ".");
    }
}
