; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %total = alloca i32, align 4
  store i32 0, i32* %total, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %i, align 4
  %Mul = mul i32 %AccessLoad1, 2
  %Add = add i32 %Mul, 1
  %Eq = icmp eq i32 %Add, 11
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %total, align 4
  %Add3 = add i32 %AccessLoad2, 100
  store i32 %Add3, i32* %total, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad4 = load i32, i32* %total, align 4
  %Add5 = add i32 %AccessLoad4, 1
  store i32 %Add5, i32* %total, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad6 = load i32, i32* %i, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad8 = load i32, i32* %total, align 4
  ret i32 %AccessLoad8
}
