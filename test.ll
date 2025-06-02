; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %sum_div = alloca i32, align 4
  store i32 0, i32* %sum_div, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LE = icmp sle i32 %AccessLoad, 100
  br i1 %LE, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* %i, align 4
  %Mod = srem i32 100, %AccessLoad3
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad4 = load i32, i32* %sum_div, align 4
  %AccessLoad5 = load i32, i32* %i, align 4
  %Add = add i32 %AccessLoad4, %AccessLoad5
  store i32 %Add, i32* %sum_div, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %WhileLoop, %IfTrue
  %AccessLoad6 = load i32, i32* %i, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad8 = load i32, i32* %sum_div, align 4
  ret i32 %AccessLoad8
}
