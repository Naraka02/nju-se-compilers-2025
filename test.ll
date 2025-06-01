; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %0 = alloca i32, align 4
  store i32 0, i32* %0, align 4
  %1 = alloca i32, align 4
  store i32 0, i32* %1, align 4
  %2 = alloca i32, align 4
  store i32 1, i32* %2, align 4
  %3 = alloca i32, align 4
  store i32 0, i32* %3, align 4
  %4 = alloca i32, align 4
  store i32 1, i32* %4, align 4
  %5 = alloca i32, align 4
  store i32 0, i32* %5, align 4
}
