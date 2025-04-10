import org.llvm4j.llvm4j.*;
import org.llvm4j.optional.Option;


public class IRVisiter extends SysYParserBaseVisitor<Value> {
    private static final Context context = new Context();
    private static final IRBuilder builder = context.newIRBuilder();
    private static final Module mod = context.newModule("module");
    private static final IntegerType i32 = context.getInt32Type();
    private static final ConstantInt zero = i32.getConstant(0, false);
    private final File outputFile;
}
