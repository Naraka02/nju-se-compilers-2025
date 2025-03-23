import java.util.ArrayList;

abstract class Type {}

class IntType extends Type {
    private static final IntType instance = new IntType();
    private IntType() {}
    public static IntType getI32() { return instance; }
}

class VoidType extends Type {
    private static final VoidType instance = new VoidType();
    private VoidType() {}
    public static VoidType getVoid() { return instance; }
}

class ArrayType extends Type {
    private Type contained;
    private int num_elements;

    public ArrayType(Type contained, int num_elements) {
        this.contained = contained;
        this.num_elements = num_elements;
    }

    public Type getContained() { return contained; }
    public int getNumElements() { return num_elements; }
}

class FunctionType extends Type {
    private Type retTy;
    private ArrayList<Type> paramsType;

    public FunctionType(Type retTy, ArrayList<Type> paramsType) {
        this.retTy = retTy;
        this.paramsType = paramsType;
    }

    public Type getRetTy() { return retTy; }
    public ArrayList<Type> getParamsType() { return paramsType; }
}