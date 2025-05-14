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
  %d = alloca i32, align 4
  store i32 7, i32* %d, align 4
  %tmp_ = load i32, i32* %d, align 4
  %tmp_1 = load i32, i32* %a, align 4
  %tmp_2 = load i32, i32* %b, align 4
  %add = add nsw i32 %tmp_1, %tmp_2
  %mul = mul nsw i32 %tmp_, %add
  %tmp_3 = load i32, i32* %c, align 4
  %div = sdiv i32 %mul, %tmp_3
  store i32 %div, i32* %d, align 4
  %tmp_4 = load i32, i32* %d, align 4
  ret i32 %tmp_4
}
