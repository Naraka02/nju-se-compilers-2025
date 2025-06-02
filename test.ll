; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %d = alloca i32, align 4
  store i32 0, i32* %d, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad3 = load i32, i32* %d, align 4
  %LT = icmp slt i32 %AccessLoad3, 1
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad4 = load i32, i32* %d, align 4
  %Add = add i32 %AccessLoad4, 1
  store i32 %Add, i32* %d, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad7 = load i32, i32* %d, align 4
  %Add9 = add i32 %AccessLoad7, 10
  ret i32 %Add9
}
