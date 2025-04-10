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
        if (ctx.PLUS() != null) {
            var labelTrue = context.newBasicBlock("true");
            var labelFalse = context.newBasicBlock("false");
            var gVal = mod.addGlobalVariable("g_var", context.getInt32Type(), Option.empty()).unwrap();
            gVal.setInitializer(zero);
            var loadInstruction = builder.buildLoad(gVal, Option.of("tmp"));
            var tmp = loadInstruction.getLValue();
            var icmp = builder.buildIntCompare(IntPredicate.Equal, tmp, zero, Option.of("cmp"));
            var tmp1 = builder.buildZeroExt(icmp, context.getInt32Type(), Option.of("tmp1"));
            var cond = builder.buildIntCompare(IntPredicate.NotEqual, tmp1, zero, Option.of("cmp"));
            var br = builder.buildConditionalBranch(cond, labelTrue, labelFalse);
        } else if (ctx.number() != null) {
            return i32.getConstant(Integer.parseInt(ctx.number().getText()), false);
        }
        return null;
    }

    public void generateIR(File outputFile) {
        mod.dump(Option.of(outputFile));
    }
}
