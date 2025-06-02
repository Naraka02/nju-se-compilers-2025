; ModuleID = 'module'
source_filename = "module"

@INIT = global i32 10
@STEP = global i32 2

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %current = alloca i32, align 4
  store i32 10, i32* %current, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad1 = load i32, i32* %current, align 4
  %LT = icmp slt i32 %AccessLoad1, 20
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %result, align 4
  %AccessLoad3 = load i32, i32* %current, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %result, align 4
  %AccessLoad4 = load i32, i32* %current, align 4
  %Add6 = add i32 %AccessLoad4, 2
  store i32 %Add6, i32* %current, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad7 = load i32, i32* %result, align 4
  ret i32 %AccessLoad7
}
