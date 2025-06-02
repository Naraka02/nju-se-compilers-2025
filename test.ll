; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %i, align 4
  %Eq = icmp eq i32 %AccessLoad1, 3
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  store i32 5, i32* %i, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %sum, align 4
  %AccessLoad3 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %sum, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad4 = load i32, i32* %i, align 4
  %Add5 = add i32 %AccessLoad4, 1
  store i32 %Add5, i32* %i, align 4
  %AccessLoad6 = load i32, i32* %i, align 4
  %GE = icmp sge i32 %AccessLoad6, 5
  br i1 %GE, label %WhileCond, label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad10 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad10
}
