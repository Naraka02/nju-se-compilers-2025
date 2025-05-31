; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileCond

WhileCond:                                        ; preds = %WhileCond, %mainEntry
  br label %WhileCond
}
