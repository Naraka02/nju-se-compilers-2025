; ModuleID = 'module'
source_filename = "module"

@GLOBAL_CONST = global i32 5
@GLOBAL_MUTABLE = global i32 10

define i32 @main() {
mainEntry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %sum, align 4
  %Add = add i32 %AccessLoad2, 10
  store i32 %Add, i32* %sum, align 4
  %AccessLoad4 = load i32, i32* %i, align 4
  %Add5 = add i32 %AccessLoad4, 1
  store i32 %Add5, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  store i32 20, i32* @GLOBAL_MUTABLE, align 4
  %AccessLoad6 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad6
}
