; ModuleID = 'module'
source_filename = "module"

@global = global i32 20

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 20, i32* %x, align 4
  %z = alloca i32, align 4
  store i32 0, i32* %z, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  store i32 14, i32* %x, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad5 = load i32, i32* %count, align 4
  %LT = icmp slt i32 %AccessLoad5, 15
  br i1 %LT, label %WhileLoop, label %IfMerge22

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad6 = load i32, i32* %x, align 4
  %Mod = srem i32 %AccessLoad6, 3
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue7, label %IfFalse

IfTrue7:                                          ; preds = %WhileLoop
  %AccessLoad8 = load i32, i32* %z, align 4
  %AccessLoad9 = load i32, i32* %x, align 4
  %Mul = mul i32 %AccessLoad9, 2
  %Add = add i32 %AccessLoad8, %Mul
  store i32 %Add, i32* %z, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad10 = load i32, i32* %z, align 4
  %Add12 = add i32 %AccessLoad10, 6
  %Add13 = add i32 %Add12, 2
  store i32 %Add13, i32* %z, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue7
  %AccessLoad14 = load i32, i32* %x, align 4
  %Sub15 = sub i32 %AccessLoad14, 1
  store i32 %Sub15, i32* %x, align 4
  %AccessLoad16 = load i32, i32* %count, align 4
  %Add17 = add i32 %AccessLoad16, 1
  store i32 %Add17, i32* %count, align 4
  br label %WhileCond

IfMerge22:                                        ; preds = %WhileCond, %IfFalse18
  %AccessLoad23 = load i32, i32* %z, align 4
  %AccessLoad24 = load i32, i32* %x, align 4
  %Add25 = add i32 %AccessLoad23, %AccessLoad24
  ret i32 %Add25
}
