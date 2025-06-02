; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 10, i32* %i, align 4
  br label %WhileLoop

WhileLoop:                                        ; preds = %mainEntry, %WhileLoop
  %AccessLoad = load i32, i32* %i, align 4
  %Sub = sub i32 %AccessLoad, 1
  store i32 %Sub, i32* %i, align 4
  br label %WhileLoop
}
