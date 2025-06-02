; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %d = alloca i32, align 4
  store i32 1, i32* %d, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad4 = load i32, i32* %d, align 4
  %LT5 = icmp slt i32 %AccessLoad4, 1
  br i1 %LT5, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad6 = load i32, i32* %d, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* %d, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad12 = load i32, i32* %d, align 4
  %Mul = mul i32 %AccessLoad12, 10
  ret i32 %Mul
}
