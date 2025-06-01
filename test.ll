; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %temp = alloca i32, align 4
  store i32 0, i32* %temp, align 4
  br label %IfTrue7

IfTrue7:                                          ; preds = %mainEntry, %IfFalse
  store i32 5, i32* %temp, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfTrue, %IfMerge, %IfFalse12, %IfTrue7, %IfMerge29, %IfMerge13
  %AccessLoad14 = load i32, i32* %counter, align 4
  %LT = icmp slt i32 %AccessLoad14, 3
  br i1 %LT, label %IfTrue18, label %WhileMerge

IfTrue18:                                         ; preds = %WhileCond, %WhileLoop
  %AccessLoad19 = load i32, i32* %temp, align 4
  %Add21 = add i32 %AccessLoad19, 10
  store i32 %Add21, i32* %temp, align 4
  br label %IfMerge29

IfMerge29:                                        ; preds = %IfMerge24, %IfFalse22, %IfTrue18, %IfFalse28, %IfTrue25
  %AccessLoad30 = load i32, i32* %counter, align 4
  %Add31 = add i32 %AccessLoad30, 1
  store i32 %Add31, i32* %counter, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad36 = load i32, i32* %temp, align 4
  %Add37 = add i32 10, %AccessLoad36
  %Add39 = add i32 %Add37, 3
  ret i32 %Add39
}
