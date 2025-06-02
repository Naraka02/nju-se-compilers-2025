; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %d = alloca i32, align 4
  store i32 7, i32* %d, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %d, align 4
  %LT = icmp slt i32 %AccessLoad, 20
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %d, align 4
  %Mul = mul i32 %AccessLoad1, 9
  %Div = sdiv i32 %Mul, 6
  store i32 %Div, i32* %d, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad10 = load i32, i32* %d, align 4
  %Add11 = add i32 15, %AccessLoad10
  ret i32 %Add11
}
