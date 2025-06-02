; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileCond1

WhileCond1:                                       ; preds = %mainEntry, %WhileCond1
  br label %WhileCond1
}
