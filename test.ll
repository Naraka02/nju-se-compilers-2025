; ModuleID = 'module'
source_filename = "module"

@flag = global i32 0

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 4
  br i1 %LT, label %WhileLoop, label %WhileMerge17

WhileLoop:                                        ; preds = %WhileCond
  store i32 0, i32* %j, align 4
  br label %WhileCond1

WhileCond1:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad2 = load i32, i32* %j, align 4
  %LT3 = icmp slt i32 %AccessLoad2, 4
  br i1 %LT3, label %WhileLoop4, label %WhileMerge

WhileLoop4:                                       ; preds = %WhileCond1
  %AccessLoad5 = load i32, i32* @flag, align 4
  %Neq = icmp ne i32 %AccessLoad5, 0
  br i1 %Neq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop4
  %AccessLoad6 = load i32, i32* %result, align 4
  %AccessLoad7 = load i32, i32* %i, align 4
  %AccessLoad8 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad7, %AccessLoad8
  %Add = add i32 %AccessLoad6, %Mul
  store i32 %Add, i32* %result, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop4
  %AccessLoad9 = load i32, i32* %result, align 4
  %AccessLoad10 = load i32, i32* %i, align 4
  %AccessLoad11 = load i32, i32* %j, align 4
  %Add12 = add i32 %AccessLoad10, %AccessLoad11
  %Sub = sub i32 %AccessLoad9, %Add12
  store i32 %Sub, i32* %result, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad13 = load i32, i32* %j, align 4
  %Add14 = add i32 %AccessLoad13, 1
  store i32 %Add14, i32* %j, align 4
  br label %WhileCond1

WhileMerge:                                       ; preds = %WhileCond1
  %AccessLoad15 = load i32, i32* %i, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %i, align 4
  br label %WhileCond

WhileMerge17:                                     ; preds = %WhileCond
  %AccessLoad18 = load i32, i32* %result, align 4
  ret i32 %AccessLoad18
}
