; ModuleID = 'module'
source_filename = "module"

@global_var = global i32 1

define i32 @main() {
mainEntry:
  br label %IfFalse

IfFalse:                                          ; preds = %mainEntry
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse
  ret i32 5
}
