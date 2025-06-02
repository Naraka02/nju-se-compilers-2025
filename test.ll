; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br i1 true, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %mainEntry
  br label %IfMerge

IfFalse:                                          ; preds = %mainEntry
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  ret i32 6
}
