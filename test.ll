; ModuleID = 'module'
source_filename = "module"

@g_var = global i32 2

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* @g_var, align 4
  %add = add i32 %load, %load1
  ret i32 %add
}
