; ModuleID = 'module'
source_filename = "module"

@INIT = global i32 5
@STEP = global i32 3
@THRESHOLD = global i32 15

define i32 @main() {
mainEntry:
  %current = alloca i32, align 4
  store i32 5, i32* %current, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileLoop

WhileLoop:                                        ; preds = %IfTrue, %mainEntry
  %AccessLoad1 = load i32, i32* %current, align 4
  %LT = icmp slt i32 %AccessLoad1, 15
  br i1 %LT, label %IfTrue, label %WhileMerge

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad3 = load i32, i32* %sum, align 4
  %AccessLoad4 = load i32, i32* %current, align 4
  %Add = add i32 %AccessLoad3, %AccessLoad4
  store i32 %Add, i32* %sum, align 4
  %AccessLoad5 = load i32, i32* %current, align 4
  %Add7 = add i32 %AccessLoad5, 3
  store i32 %Add7, i32* %current, align 4
  %AccessLoad8 = load i32, i32* %current, align 4
  %LE = icmp sle i32 %AccessLoad8, 15
  br i1 %LE, label %WhileLoop, label %WhileMerge

WhileMerge:                                       ; preds = %IfTrue, %WhileLoop
  %AccessLoad13 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad13
}
