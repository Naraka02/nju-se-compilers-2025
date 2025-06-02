; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileCond

WhileCond:                                        ; preds = %mainEntry
  br label %WhileLoop

WhileLoop:                                        ; preds = %WhileCond
  br label %WhileCond1

WhileCond1:                                       ; preds = %WhileLoop2, %WhileLoop
  br label %WhileLoop2

WhileLoop2:                                       ; preds = %WhileCond1
  br label %WhileCond1
}
