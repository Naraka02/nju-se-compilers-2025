; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 3
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %i, align 4
  %LT2 = icmp slt i32 %AccessLoad1, 2
  br i1 %LT2, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad3 = load i32, i32* %sum, align 4
  %AccessLoad4 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad3, %AccessLoad4
  store i32 %Add, i32* %sum, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad5 = load i32, i32* %sum, align 4
  %Mul = mul i32 %AccessLoad5, 2
  store i32 %Mul, i32* %sum, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad6 = load i32, i32* %i, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad8 = load i32, i32* %sum, align 4
  %GT = icmp sgt i32 %AccessLoad8, 2
  br i1 %GT, label %IfTrue9, label %IfFalse12

IfTrue9:                                          ; preds = %WhileMerge
  %AccessLoad10 = load i32, i32* %sum, align 4
  %Mul11 = mul i32 %AccessLoad10, 3
  ret i32 %Mul11

IfFalse12:                                        ; preds = %WhileMerge
  ret i32 100
}
