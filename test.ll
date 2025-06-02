; ModuleID = 'module'
source_filename = "module"

@MAX_ITER = global i32 10
@STEP = global i32 2

define i32 @main() {
mainEntry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %count, align 4
  %LT = icmp slt i32 %AccessLoad, 10
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %sum, align 4
  %AccessLoad3 = load i32, i32* %count, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %sum, align 4
  %AccessLoad4 = load i32, i32* %count, align 4
  %Add6 = add i32 %AccessLoad4, 2
  store i32 %Add6, i32* %count, align 4
  %AccessLoad7 = load i32, i32* %count, align 4
  %LT9 = icmp slt i32 %AccessLoad7, 10
  br i1 %LT9, label %WhileCond, label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad10 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad10
}
