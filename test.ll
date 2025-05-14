; ModuleID = 'module'
source_filename = "module"

@a = global i32 1
@b = global i32 0

define i32 @main() {
mainEntry:
  %c = alloca i32, align 4
  store i32 3, i32* %c, align 4
  %tmp_ = load i32, i32* %c, align 4
  %tmp_1 = load i32, i32* @a, align 4
  %add = add nsw i32 %tmp_, %tmp_1
  %add2 = add nsw i32 %add, 1
  store i32 %add2, i32* @b, align 4
  %d = alloca i32, align 4
  store i32 10, i32* %d, align 4
  %tmp_3 = load i32, i32* @a, align 4
  %tmp_4 = load i32, i32* @b, align 4
  %add5 = add nsw i32 %tmp_3, %tmp_4
  %tmp_6 = load i32, i32* %c, align 4
  %add7 = add nsw i32 %add5, %tmp_6
  %tmp_8 = load i32, i32* %d, align 4
  %add9 = add nsw i32 %add7, %tmp_8
  ret i32 %add9
}
