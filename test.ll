; ModuleID = 'module'
source_filename = "module"

@mutableGlobal = global i32 5

define i32 @main() {
mainEntry:
  store i32 10, i32* @mutableGlobal, align 4
  ret i32 26
}
