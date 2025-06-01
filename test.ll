; ModuleID = 'module'
source_filename = "module"

@flag = global i32 0

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 4
  br i1 %LT, label %WhileLoop, label %WhileMerge8

WhileLoop:                                        ; preds = %WhileCond
  store i32 0, i32* %j, align 4
  br label %WhileCond1

WhileCond1:                                       ; preds = %WhileLoop4, %WhileLoop
  %AccessLoad2 = load i32, i32* %j, align 4
  %LT3 = icmp slt i32 %AccessLoad2, 4
  br i1 %LT3, label %WhileLoop4, label %WhileMerge

WhileLoop4:                                       ; preds = %WhileCond1
  %AccessLoad5 = load i32, i32* %j, align 4
  %Add = add i32 %AccessLoad5, 1
  store i32 %Add, i32* %j, align 4
  br label %WhileCond1

WhileMerge:                                       ; preds = %WhileCond1
  %AccessLoad6 = load i32, i32* %i, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* %i, align 4
  br label %WhileCond

WhileMerge8:                                      ; preds = %WhileCond
  %AccessLoad9 = load i32, i32* %result, align 4
  ret i32 %AccessLoad9
}
