; ModuleID = 'module'
source_filename = "module"

@global_var = global i32 1

define i32 @main() {
mainEntry:
  %num = alloca i32, align 4
  store i32 1, i32* %num, align 4
  %c = alloca i32, align 4
  store i32 1, i32* %c, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %IfFalse

IfFalse:                                          ; preds = %mainEntry
  store i32 2, i32* %num, align 4
  store i32 1, i32* %i, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  ret i32 5
}
