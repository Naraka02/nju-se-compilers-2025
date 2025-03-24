import java.util.HashMap;
import java.util.Map;

class SymbolTable {
    private Map<String, Type> symbols = new HashMap<>();
    SymbolTable parent;

    public SymbolTable() {}

    public SymbolTable(SymbolTable parent) {
        this.parent = parent;
    }

    public void put(String name, Type type) {
        symbols.put(name, type);
    }

    public Type find(String name) {
        System.out.println(name);
        Type type;
        if (name.contains("[")) {
            String arrayName = name.substring(0, name.indexOf("["));
            type = symbols.get(arrayName);
            ArrayType arrayType = (ArrayType) type;
            while (name.endsWith("]")) {
                 type = arrayType.getContained();
                 arrayType = (ArrayType) type;
                 name = name.substring(0, name.lastIndexOf("["));
            }
        } else {
            type = symbols.get(name);
        }
        System.out.println(type);
        if (type == null && parent != null) {
            return parent.find(name);
        }
        return type;
    }

    public boolean containsInCurrentScope(String name) {
        return symbols.containsKey(name);
    }
}