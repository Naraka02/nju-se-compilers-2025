; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileCond

WhileCond:                                        ; preds = %mainEntry
  br label %WhileMerge

WhileMerge:                                       ; preds = %WhileCond
  ret i32 0
}
