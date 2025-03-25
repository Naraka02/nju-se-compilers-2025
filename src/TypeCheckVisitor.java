import org.antlr.v4.runtime.ParserRuleContext;

import java.util.ArrayList;

public class TypeCheckVisitor extends SysYParserBaseVisitor<Type> {

    private final SymbolTable globalScope = new SymbolTable();
    private SymbolTable curScope = globalScope;
    private boolean hasError = false;


}