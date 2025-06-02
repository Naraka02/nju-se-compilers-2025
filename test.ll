; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 10
  br i1 %LT, label %IfTrue, label %WhileMerge23

IfTrue:                                           ; preds = %WhileCond
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %WhileCond2

WhileCond2:                                       ; preds = %IfMerge, %IfTrue
  %AccessLoad3 = load i32, i32* %j, align 4
  %LT4 = icmp slt i32 %AccessLoad3, 5
  br i1 %LT4, label %WhileLoop5, label %WhileMerge

WhileLoop5:                                       ; preds = %WhileCond2
  %AccessLoad6 = load i32, i32* %i, align 4
  %Mod = srem i32 %AccessLoad6, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue7, label %IfFalse

IfTrue7:                                          ; preds = %WhileLoop5
  %AccessLoad8 = load i32, i32* %sum, align 4
  %AccessLoad9 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad8, %AccessLoad9
  %AccessLoad10 = load i32, i32* %j, align 4
  %Add11 = add i32 %Add, %AccessLoad10
  store i32 %Add11, i32* %sum, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop5
  %AccessLoad12 = load i32, i32* %sum, align 4
  %AccessLoad13 = load i32, i32* %i, align 4
  %AccessLoad14 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad13, %AccessLoad14
  %Sub = sub i32 %AccessLoad12, %Mul
  store i32 %Sub, i32* %sum, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue7
  %AccessLoad15 = load i32, i32* %j, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %j, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %WhileCond2
  %AccessLoad21 = load i32, i32* %i, align 4
  %Add22 = add i32 %AccessLoad21, 1
  store i32 %Add22, i32* %i, align 4
  br label %WhileCond

WhileMerge23:                                     ; preds = %WhileCond
  %AccessLoad26 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad26
}
