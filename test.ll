; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 4, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 5, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 6, i32* %c, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tmp_1 = load i32, i32* %b, align 4
  %add = add nsw i32 %tmp_, %tmp_1
  %tmp_2 = load i32, i32* %c, align 4
  %div = sdiv i32 %add, %tmp_2
  ret i32 %div
}
