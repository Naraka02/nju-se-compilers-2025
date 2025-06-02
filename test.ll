; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %total = alloca i32, align 4
  store i32 0, i32* %total, align 4
  %continue_flag = alloca i32, align 4
  store i32 1, i32* %continue_flag, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfTrue6, %IfFalse9, %mainEntry
  %AccessLoad = load i32, i32* %continue_flag, align 4
  %tobool = icmp ne i32 %AccessLoad, 0
  br i1 %tobool, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %counter, align 4
  %LT = icmp slt i32 %AccessLoad1, 10
  br i1 %LT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %total, align 4
  %AccessLoad3 = load i32, i32* %counter, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %total, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  store i32 0, i32* %continue_flag, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad4 = load i32, i32* %counter, align 4
  %LT5 = icmp slt i32 %AccessLoad4, 10
  br i1 %LT5, label %IfTrue6, label %IfFalse9

IfTrue6:                                          ; preds = %IfMerge
  %AccessLoad7 = load i32, i32* %counter, align 4
  %Add8 = add i32 %AccessLoad7, 1
  store i32 %Add8, i32* %counter, align 4
  br label %WhileCond

IfFalse9:                                         ; preds = %IfMerge
  store i32 0, i32* %continue_flag, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad11 = load i32, i32* %total, align 4
  ret i32 %AccessLoad11
}
