; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %0 = alloca i32, align 4
  store i32 0, i32* %0, align 4
}
