; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileLoop

WhileLoop:                                        ; preds = %mainEntry, %WhileLoop
  %AccessLoad = load i32, i32* %sum, align 4
  %Add = add i32 %AccessLoad, 20
  store i32 %Add, i32* %sum, align 4
  %AccessLoad1 = load i32, i32* %i, align 4
  %Add2 = add i32 %AccessLoad1, 1
  store i32 %Add2, i32* %i, align 4
  br label %WhileLoop
}
