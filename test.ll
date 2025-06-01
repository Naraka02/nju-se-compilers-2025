; ModuleID = 'module'
source_filename = "module"

@g1 = global i32 1
@g2 = global i32 2

define i32 @main() {
WhileCond:
  %AccessLoad = load i32, i32* @g1, align 4
  %GT = icmp sgt i32 %AccessLoad, 0
  br i1 %GT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* @g2, align 4
  %LT = icmp slt i32 %AccessLoad1, 1
  br i1 %LT, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* @g1, align 4
  %Add = add i32 %AccessLoad2, 1
  store i32 %Add, i32* @g1, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %WhileLoop, %IfTrue
  %AccessLoad3 = load i32, i32* @g2, align 4
  %Sub = sub i32 %AccessLoad3, 1
  store i32 %Sub, i32* @g2, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  ret i32 -1
}
