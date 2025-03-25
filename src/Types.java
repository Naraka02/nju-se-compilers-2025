
    abstract class Type {
        abstract boolean isSameType(Type other);
    }

    class IntType extends Type {
        public static Type getI32() {
            return new IntType();
        }

        @Override
        boolean isSameType(Type other) {
            return other instanceof IntType;
        }
    }

    class VoidType extends Type {

        public static Type getVoidType() {
            return new VoidType();
        }

        @Override
        boolean isSameType(Type other) {
            return other instanceof VoidType;
        }
    }

    class ArrayType extends Type {
        Type baseType;
        int size;

        ArrayType(Type baseType, int size) {
            this.baseType = baseType;
            this.size = size;
        }

        @Override
        boolean isSameType(Type other) {
            if (other instanceof ArrayType) {
                ArrayType otherArrayType = (ArrayType) other;
                return baseType.isSameType(otherArrayType.baseType);
            }
            return false;
        }
    }

    class FuncType extends Type {
        Type returnType;
        Type[] paramTypes;

        FuncType(Type returnType, Type[] paramTypes) {
            this.returnType = returnType;
            this.paramTypes = paramTypes;
        }

        @Override
        boolean isSameType(Type other) {
            if (other instanceof FuncType) {
                FuncType otherFuncType = (FuncType) other;
                if (!returnType.isSameType(otherFuncType.returnType)) {
                    return false;
                }
                if (paramTypes.length != otherFuncType.paramTypes.length) {
                    return false;
                }
                for (int i = 0; i < paramTypes.length; i++) {
                    if (!paramTypes[i].isSameType(otherFuncType.paramTypes[i])) {
                        return false;
                    }
                }
                return true;
            }
            return false;
        }
    }

