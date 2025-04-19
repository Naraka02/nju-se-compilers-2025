; ModuleID = 'module'
source_filename = "module"

define i32 @f(i32 %0) {
mainEntry:
  %i = alloca i32, align 4
  store i32 %0, i32* %i, align 4
  %load = load i32, i32* %i, align 4
  ret i32 %load
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %load = load i32, i32* %a, align 4
  %call_f = call i32 @f(i32 %load)
  ret i32 %call_f
}
