; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileCond1

WhileCond1:                                       ; preds = %WhileCond1, %mainEntry
  br label %WhileCond1
}
