; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfTrue, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 10
  br i1 %LT, label %IfTrue, label %WhileMerge

IfTrue:                                           ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %sum, align 4
  %AccessLoad3 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %sum, align 4
  %AccessLoad4 = load i32, i32* %i, align 4
  %Add5 = add i32 %AccessLoad4, 1
  store i32 %Add5, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad11 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad11
}
