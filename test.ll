; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %b = alloca i32, align 4
  store i32 5, i32* %b, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %mainEntry, %WhileLoop
  %AccessLoad2 = load i32, i32* %b, align 4
  %LT = icmp slt i32 %AccessLoad2, 20
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* %b, align 4
  %Add4 = add i32 %AccessLoad3, 2
  store i32 %Add4, i32* %b, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %0 = load i32, i32* %b, align 4
  ret i32 %0
}
