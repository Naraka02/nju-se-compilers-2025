; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 3
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %sum, align 4
  %AccessLoad2 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad1, %AccessLoad2
  store i32 %Add, i32* %sum, align 4
  %AccessLoad3 = load i32, i32* %i, align 4
  %Add4 = add i32 %AccessLoad3, 1
  store i32 %Add4, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad5 = load i32, i32* %sum, align 4
  %GT = icmp sgt i32 %AccessLoad5, 0
  br i1 %GT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileMerge
  %AccessLoad6 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad6

IfFalse:                                          ; preds = %WhileMerge
  ret i32 0
}
