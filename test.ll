; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 8, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 0, i32* %y, align 4
  %continue_loop = alloca i32, align 4
  store i32 1, i32* %continue_loop, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfFalse8, %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %continue_loop, align 4
  %tobool = icmp ne i32 %AccessLoad, 0
  br i1 %tobool, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %x, align 4
  %GT = icmp sgt i32 %AccessLoad1, 5
  br i1 %GT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %y, align 4
  %AccessLoad3 = load i32, i32* %x, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %y, align 4
  %AccessLoad4 = load i32, i32* %x, align 4
  %Sub = sub i32 %AccessLoad4, 1
  store i32 %Sub, i32* %x, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  store i32 0, i32* %continue_loop, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad5 = load i32, i32* %x, align 4
  %GT6 = icmp sgt i32 %AccessLoad5, 5
  br i1 %GT6, label %WhileCond, label %IfFalse8

IfFalse8:                                         ; preds = %IfMerge
  store i32 0, i32* %continue_loop, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad11 = load i32, i32* %y, align 4
  ret i32 %AccessLoad11
}
