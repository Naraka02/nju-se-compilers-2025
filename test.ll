; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  %k = alloca i32, align 4
  store i32 0, i32* %k, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 3
  br i1 %LT, label %WhileLoop, label %WhileMerge21

WhileLoop:                                        ; preds = %WhileCond
  store i32 0, i32* %j, align 4
  br label %WhileCond1

WhileCond1:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad2 = load i32, i32* %j, align 4
  %LT3 = icmp slt i32 %AccessLoad2, 3
  br i1 %LT3, label %WhileLoop4, label %WhileMerge

WhileLoop4:                                       ; preds = %WhileCond1
  %AccessLoad5 = load i32, i32* %i, align 4
  %AccessLoad6 = load i32, i32* %j, align 4
  %Add = add i32 %AccessLoad5, %AccessLoad6
  %Mod = srem i32 %Add, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop4
  %AccessLoad7 = load i32, i32* %i, align 4
  %AccessLoad8 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad7, %AccessLoad8
  %Add9 = add i32 %Mul, 2
  store i32 %Add9, i32* %k, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop4
  %AccessLoad10 = load i32, i32* %i, align 4
  %AccessLoad11 = load i32, i32* %j, align 4
  %Mul12 = mul i32 %AccessLoad11, 2
  %Add13 = add i32 %AccessLoad10, %Mul12
  store i32 %Add13, i32* %k, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad14 = load i32, i32* %sum, align 4
  %AccessLoad15 = load i32, i32* %k, align 4
  %Add16 = add i32 %AccessLoad14, %AccessLoad15
  store i32 %Add16, i32* %sum, align 4
  %AccessLoad17 = load i32, i32* %j, align 4
  %Add18 = add i32 %AccessLoad17, 1
  store i32 %Add18, i32* %j, align 4
  br label %WhileCond1

WhileMerge:                                       ; preds = %WhileCond1
  %AccessLoad19 = load i32, i32* %i, align 4
  %Add20 = add i32 %AccessLoad19, 1
  store i32 %Add20, i32* %i, align 4
  br label %WhileCond

WhileMerge21:                                     ; preds = %WhileCond
  %AccessLoad22 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad22
}
