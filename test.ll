; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %IfTrue

IfTrue:                                           ; preds = %mainEntry
  ret i32 15
}
