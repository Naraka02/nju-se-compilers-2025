; ModuleID = 'module'
source_filename = "module"

@FLAG = global i32 1
@VALUE_A = global i32 10
@VALUE_B = global i32 20

define i32 @main() {
mainEntry:
  store i32 0, i32* @FLAG, align 4
  ret i32 100
}
