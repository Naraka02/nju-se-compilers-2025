; ModuleID = 'module'
source_filename = "module"

@global_var = global i32 1

define i32 @main() {
mainEntry:
  %num = alloca i32, align 4
  store i32 1, i32* %num, align 4
  %c = alloca i32, align 4
  %tmp_ = load i32, i32* %num, align 4
  store i32 %tmp_, i32* %c, align 4
  %tmp_1 = load i32, i32* %num, align 4
  %tmp_2 = load i32, i32* %num, align 4
  %mul = mul nsw i32 %tmp_1, %tmp_2
  %tmp_3 = load i32, i32* %c, align 4
  %add = add nsw i32 %mul, %tmp_3
  ret i32 %add
}
