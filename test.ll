; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %flag = alloca i32, align 4
  store i32 1, i32* %flag, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfFalse8, %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %flag, align 4
  %tobool = icmp ne i32 %AccessLoad, 0
  br i1 %tobool, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %a, align 4
  %LT = icmp slt i32 %AccessLoad1, 20
  br i1 %LT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad3 = load i32, i32* %a, align 4
  %Add = add i32 %AccessLoad3, 5
  store i32 %Add, i32* %a, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  store i32 0, i32* %flag, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad4 = load i32, i32* %a, align 4
  %LT6 = icmp slt i32 %AccessLoad4, 20
  br i1 %LT6, label %WhileCond, label %IfFalse8

IfFalse8:                                         ; preds = %IfMerge
  store i32 0, i32* %flag, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad10 = load i32, i32* %a, align 4
  ret i32 %AccessLoad10
}
