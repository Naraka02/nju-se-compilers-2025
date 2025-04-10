; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %res = call i32 @main()
  ret i32 %res
}
