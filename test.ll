; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
IfMerge:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %n = alloca i32, align 4
  store i32 0, i32* %n, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %IfMerge
  %AccessLoad12 = load i32, i32* %n, align 4
  %LT = icmp slt i32 %AccessLoad12, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad13 = load i32, i32* %sum, align 4
  %AccessLoad14 = load i32, i32* %n, align 4
  %Add15 = add i32 %AccessLoad13, %AccessLoad14
  store i32 %Add15, i32* %sum, align 4
  %AccessLoad16 = load i32, i32* %n, align 4
  %Add17 = add i32 %AccessLoad16, 1
  store i32 %Add17, i32* %n, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad28 = load i32, i32* %sum, align 4
  %Sub29 = sub i32 %AccessLoad28, 10
  %Add30 = add i32 0, %Sub29
  %Add33 = add i32 %Add30, 0
  ret i32 %Add33
}
