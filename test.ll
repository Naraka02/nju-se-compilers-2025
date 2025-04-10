; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br i1 false, label %true, label %false
  ret void
}
