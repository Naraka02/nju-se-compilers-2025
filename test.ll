; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %s = alloca i32, align 4
  store i32 0, i32* %s, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 10
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %i, align 4
  %LT2 = icmp slt i32 %AccessLoad1, 5
  br i1 %LT2, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad3 = load i32, i32* %s, align 4
  %Add = add i32 %AccessLoad3, 1
  store i32 %Add, i32* %s, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad4 = load i32, i32* %s, align 4
  %Add5 = add i32 %AccessLoad4, 2
  store i32 %Add5, i32* %s, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad6 = load i32, i32* %i, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad8 = load i32, i32* %s, align 4
  %GT = icmp sgt i32 %AccessLoad8, 15
  br i1 %GT, label %IfTrue9, label %IfMerge12

IfTrue9:                                          ; preds = %WhileMerge
  %AccessLoad10 = load i32, i32* %s, align 4
  %Mul = mul i32 %AccessLoad10, 2
  ret i32 %Mul

IfMerge12:                                        ; preds = %WhileMerge
  %AccessLoad13 = load i32, i32* %s, align 4
  ret i32 %AccessLoad13
}
