; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  br i1 false, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad = load i32, i32* %a, align 4
  %Add = add i32 %AccessLoad, 1
  store i32 %Add, i32* %a, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  store i32 3, i32* %a, align 4
  ret i32 0
}
