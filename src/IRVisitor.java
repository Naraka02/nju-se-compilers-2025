import org.llvm4j.llvm4j.*;
import org.llvm4j.llvm4j.Module;
import org.llvm4j.llvm4j.Type;
import org.llvm4j.optional.Option;

import java.io.File;


public class IRVisitor extends SysYParserBaseVisitor<Value> {
    private static final Context context = new Context();
    private static final IRBuilder builder = context.newIRBuilder();
    private static final Module mod = context.newModule("module");
    private static final IntegerType i32 = context.getInt32Type();
    private static final ConstantInt zero = i32.getConstant(0, false);

    Function curFunc = null;

    @Override
    public Value visitFuncDef(SysYParser.FuncDefContext ctx) {
        String funcName = ctx.IDENT().getText();
        var func = mod.addFunction(funcName, context.getFunctionType(i32, new Type[] {}, false));
        curFunc = func;
        var entryBlock = context.newBasicBlock(func.getName() + "Entry");
        func.addBasicBlock(entryBlock);
        builder.positionAfter(entryBlock);
        visitBlock(ctx.block());
        return func;
    }

    @Override
    public Value visitStmt(SysYParser.StmtContext ctx) {
        if (ctx.RETURN() != null) {
            var ret = builder.buildCall(curFunc, new Value[] {}, Option.of("res"));
            builder.buildReturn(Option.of(ret));
            System.out.println("return " + ret);
        }
        return null;
    }

    public void generateIR(File outputFile) {
        mod.dump(Option.of(outputFile));
    }
}
