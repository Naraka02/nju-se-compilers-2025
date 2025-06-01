; ModuleID = 'module'
source_filename = "module"

@flag = global i32 0

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 4
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  store i32 0, i32* %j, align 4
  %AccessLoad1 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad1, 1
  store i32 %Add, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %result, align 4
  ret i32 %AccessLoad2
}
