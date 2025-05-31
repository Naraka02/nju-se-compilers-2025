; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %GT = icmp sgt i32 %AccessLoad, 10
  br i1 %GT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %sum, align 4
  %AccessLoad3 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %sum, align 4
  %AccessLoad4 = load i32, i32* %i, align 4
  %Add5 = add i32 %AccessLoad4, 1
  store i32 %Add5, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad6 = load i32, i32* %sum, align 4
  %Eq = icmp eq i32 %AccessLoad6, 0
  br i1 %Eq, label %IfMerge, label %IfMerge

IfMerge:                                          ; preds = %WhileMerge, %WhileMerge
  ret i32 0
}
