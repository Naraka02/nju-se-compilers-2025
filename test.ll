; ModuleID = 'module'
source_filename = "module"

@global_var = global i32 1

define i32 @main() {
mainEntry:
  br label %IfMerge

IfMerge:                                          ; preds = %mainEntry
  ret i32 5
}
