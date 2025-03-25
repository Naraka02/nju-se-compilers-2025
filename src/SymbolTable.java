import java.util.HashMap;
import java.util.Map;

class SymbolTable {
    private final Map<String, Type> symbols = new HashMap<>();
    SymbolTable parent;

    public SymbolTable() {}

    public SymbolTable(SymbolTable parent) {
        this.parent = parent;
    }

    public void put(String name, Type type) {
        symbols.put(name, type);
    }

    public Type find(String name) {
        Type type;
        if (name.contains("[")) {
            String arrayName = name.substring(0, name.indexOf("["));
            type = symbols.get(arrayName);
            if (type instanceof IntType) {
                return IntType.getI32();
            }
            if (type == null && parent != null) {
                return parent.find(arrayName);
            }
            ArrayType arrayType = (ArrayType) type;
            while (name.endsWith("]")) {
                if (arrayType == null) {
                    return IntType.getI32();
                }
                type = arrayType.getContained();
                arrayType = type instanceof ArrayType ? (ArrayType) type : null;
                name = name.substring(0, name.lastIndexOf("["));
            }
        } else if (name.contains("(")) {
            name = name.substring(0, name.indexOf("("));
            type = symbols.get(name);
        } else {
            type = symbols.get(name);
        }
        if (type == null && parent != null) {
            return parent.find(name);
        }
        return type;
    }

    public boolean isSameType(Type lType, Type rType) {
        if (lType instanceof ArrayType && rType instanceof ArrayType) {
            return isSameType(((ArrayType) lType).getContained(), ((ArrayType) rType).getContained());
        }
        return lType.equals(rType);
    }

    public boolean containsInCurrentScope(String name) {
        return symbols.containsKey(name);
    }
}