; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge24, %mainEntry
  br label %WhileLoop

WhileLoop:                                        ; preds = %WhileCond
  br label %WhileCond2

WhileCond2:                                       ; preds = %WhileLoop
  br label %WhileMerge

WhileMerge:                                       ; preds = %WhileCond2, %IfTrue
  br label %IfFalse20

IfFalse20:                                        ; preds = %WhileMerge
  br label %IfMerge21

IfMerge21:                                        ; preds = %IfFalse20
  br label %IfMerge24

IfMerge24:                                        ; preds = %IfMerge21
  br label %WhileCond
}
