; ModuleID = 'module'
source_filename = "module"

@global = global i32 1

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32* %a, i32 2, align 8
  ret i32 18
}
