; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %s = alloca i32, align 4
  store i32 0, i32* %s, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge15

WhileLoop:                                        ; preds = %WhileCond
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %WhileCond1

WhileCond1:                                       ; preds = %WhileLoop4, %WhileLoop
  %AccessLoad2 = load i32, i32* %j, align 4
  %LT3 = icmp slt i32 %AccessLoad2, 0
  br i1 %LT3, label %WhileLoop4, label %WhileMerge

WhileLoop4:                                       ; preds = %WhileCond1
  %AccessLoad5 = load i32, i32* %s, align 4
  %AccessLoad6 = load i32, i32* %i, align 4
  %AccessLoad7 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad6, %AccessLoad7
  %Add = add i32 %AccessLoad5, %Mul
  store i32 %Add, i32* %s, align 4
  %AccessLoad8 = load i32, i32* %j, align 4
  %Add9 = add i32 %AccessLoad8, 1
  store i32 %Add9, i32* %j, align 4
  br label %WhileCond1

WhileMerge:                                       ; preds = %WhileCond1
  %AccessLoad10 = load i32, i32* %s, align 4
  %AccessLoad11 = load i32, i32* %i, align 4
  %Add12 = add i32 %AccessLoad10, %AccessLoad11
  store i32 %Add12, i32* %s, align 4
  %AccessLoad13 = load i32, i32* %i, align 4
  %Add14 = add i32 %AccessLoad13, 1
  store i32 %Add14, i32* %i, align 4
  br label %WhileCond

WhileMerge15:                                     ; preds = %WhileCond
  %AccessLoad18 = load i32, i32* %s, align 4
  ret i32 %AccessLoad18
}
