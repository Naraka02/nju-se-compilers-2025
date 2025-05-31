; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileMerge

WhileMerge:                                       ; preds = %mainEntry
  ret i32 0
}
