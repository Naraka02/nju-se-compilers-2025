; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %IfMerge

IfMerge:                                          ; preds = %mainEntry, %IfFalse, %WhileMerge
  ret i32 10
}
