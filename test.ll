; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad3 = load i32, i32* %i, align 4
  %LT4 = icmp slt i32 %AccessLoad3, 3
  br i1 %LT4, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad5 = load i32, i32* %sum, align 4
  %Add = add i32 %AccessLoad5, 10
  store i32 %Add, i32* %sum, align 4
  %AccessLoad7 = load i32, i32* %i, align 4
  %Add8 = add i32 %AccessLoad7, 1
  store i32 %Add8, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad9 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad9
}
