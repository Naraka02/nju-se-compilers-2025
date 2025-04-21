; ModuleID = 'module'
source_filename = "module"

define i32 @f(i32 %0, i32 %1) {
fEntry:
  %a = alloca i32, align 4
  store i32 %0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %1, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* %b, align 4
  %add = add i32 %load, %load1
  ret i32 %add
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 3, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* %b, align 4
  %call_f = call i32 @f(i32 %load, i32 %load1)
  ret i32 %call_f
}
