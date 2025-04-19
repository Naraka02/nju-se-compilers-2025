; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %max = alloca i32, align 4
  store i32 2147483647, i32* %max, align 4
  %min = alloca i32, align 4
  store i32 -2147483648, i32* %min, align 4
  %load = load i32, i32* %max, align 4
  %load1 = load i32, i32* %min, align 4
  %add = add nuw i32 %load, %load1
  ret i32 %add
}
