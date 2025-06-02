; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 10
  br i1 %LT, label %IfTrue, label %WhileMerge23

IfTrue:                                           ; preds = %WhileCond
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %WhileCond2

WhileCond2:                                       ; preds = %WhileLoop5, %IfTrue
  %AccessLoad3 = load i32, i32* %j, align 4
  %LT4 = icmp slt i32 %AccessLoad3, 5
  br i1 %LT4, label %WhileLoop5, label %WhileMerge

WhileLoop5:                                       ; preds = %WhileCond2
  %AccessLoad15 = load i32, i32* %j, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %j, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %WhileCond2
  %AccessLoad21 = load i32, i32* %i, align 4
  %Add22 = add i32 %AccessLoad21, 1
  store i32 %Add22, i32* %i, align 4
  br label %WhileCond

WhileMerge23:                                     ; preds = %WhileCond
  ret i32 0
}
