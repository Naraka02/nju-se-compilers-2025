; ModuleID = 'module'
source_filename = "module"

@UNUSED_GLOBAL = global i32 42
@USED_GLOBAL = global i32 5

define i32 @main() {
mainEntry:
  ret i32 10
}
