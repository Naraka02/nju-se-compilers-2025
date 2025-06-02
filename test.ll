; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileLoop2

WhileLoop2:                                       ; preds = %WhileLoop2, %mainEntry
  br label %WhileLoop2
}
