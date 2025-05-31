; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %IfFalse

IfTrue:                                           ; No predecessors!
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %IfTrue
  br label %WhileLoop

WhileLoop:                                        ; preds = %WhileCond
  br label %WhileCond

WhileMerge:                                       ; No predecessors!
  store i32 20, i32* %i, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %mainEntry
  store i32 10, i32* %i, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %WhileMerge
  %AccessLoad1 = load i32, i32* %i, align 4
  ret i32 %AccessLoad1
}
