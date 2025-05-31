; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 10, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge9, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 14
  br i1 %LT, label %WhileLoop, label %WhileMerge10

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad1, 1
  store i32 %Add, i32* %i, align 4
  %AccessLoad2 = load i32, i32* %i, align 4
  %GT = icmp sgt i32 %AccessLoad2, 15
  br i1 %GT, label %IfMerge9, label %IfFalse

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad5 = load i32, i32* %i, align 4
  %LT6 = icmp slt i32 %AccessLoad5, 1
  br i1 %LT6, label %IfTrue7, label %IfMerge9

IfTrue7:                                          ; preds = %IfFalse
  ret i32 3

IfMerge9:                                         ; preds = %IfFalse, %WhileLoop
  store i32 2, i32* %i, align 4
  br label %WhileCond

WhileMerge10:                                     ; preds = %WhileCond
  ret i32 0
}
