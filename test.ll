; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 2, i32* %a, align 4
  %gep = getelementptr inbounds i32, i32* %a, i32 0
  %load = load i32, i32* %gep, align 4
  ret i32 %load
}
