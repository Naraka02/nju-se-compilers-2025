; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileMerge

WhileMerge:                                       ; preds = %mainEntry, %WhileLoop, %WhileCond
  ret i32 0
}
