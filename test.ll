; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileCond3

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad2, 1
  store i32 %Add, i32* %i, align 4
  br label %WhileCond

WhileCond3:                                       ; preds = %WhileCond, %WhileCond3
  %AccessLoad5 = load i32, i32* %i, align 4
  %Add6 = add i32 %AccessLoad5, 1
  store i32 %Add6, i32* %i, align 4
  br label %WhileCond3
}
