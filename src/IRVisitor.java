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
            if (ctx.exp() != null) {
                var ret = visit(ctx.exp());
                builder.buildReturn(Option.of(ret));
            }
        }
        return null;
    }

    @Override
    public Value visitExp(SysYParser.ExpContext ctx) {
        String exp = ctx.getText();
        int num = Integer.parseInt(exp);
        return i32.getConstant(num, false);
    }

    public void generateIR(File outputFile) {
        mod.dump(Option.of(outputFile));
    }
}
