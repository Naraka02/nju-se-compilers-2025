; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  %result = alloca i32, align 4
  %tmp_ = load i32, i32* %a, align 4
  store i32 %tmp_, i32* %result, align 4
  %tmp_1 = load i32, i32* %b, align 4
  %tmp_2 = load i32, i32* %result, align 4
  ret i32 %tmp_2
}
