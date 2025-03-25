import java.util.HashMap;

public class SymbolTable {
    HashMap<String, Type> table = new HashMap<>();
    SymbolTable parent = null;

    public SymbolTable(SymbolTable parent) {
        this.parent = parent;
    }

    public void put(String key, Type value) {
        table.put(key, value);
    }

    public Type get(String key) {
        if (table.containsKey(key)) {
            return table.get(key);
        }
        if (parent != null) {
            return parent.get(key);
        }
        return null;
    }

    public Type find(String key) {
        if (table.containsKey(key)) {
            return table.get(key);
        }
        if (parent != null) {
            return parent.find(key);
        }
        return null;
    }

    public void print() {
        for (String key : table.keySet()) {
            System.out.println(key + " : " + table.get(key));
        }
    }

    public boolean inCurrentScope(String key) {
        return table.containsKey(key);
    }
}
