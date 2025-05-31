; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %IfFalse

IfFalse:                                          ; preds = %mainEntry
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse
  ret i32 10
}
