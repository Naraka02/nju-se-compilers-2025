; ModuleID = 'module'
source_filename = "module"

@g1 = global i32 2
@g2 = global i32 3

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %t = alloca i32, align 4
  store i32 0, i32* %t, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 15
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %a, align 4
  %AccessLoad2 = load i32, i32* %b, align 4
  %Add = add i32 %AccessLoad1, %AccessLoad2
  store i32 %Add, i32* %t, align 4
  %AccessLoad3 = load i32, i32* %b, align 4
  store i32 %AccessLoad3, i32* %a, align 4
  %AccessLoad4 = load i32, i32* %t, align 4
  store i32 %AccessLoad4, i32* %b, align 4
  %AccessLoad5 = load i32, i32* %i, align 4
  %Add6 = add i32 %AccessLoad5, 1
  store i32 %Add6, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad7 = load i32, i32* %a, align 4
  %AccessLoad8 = load i32, i32* %b, align 4
  %Add9 = add i32 %AccessLoad7, %AccessLoad8
  ret i32 %Add9
}
