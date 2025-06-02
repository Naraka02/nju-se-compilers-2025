; ModuleID = 'module'
source_filename = "module"

@MAX_VALUE = global i32 100
@MIN_VALUE = global i32 10

define i32 @main() {
mainEntry:
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %IfTrue, %mainEntry
  %AccessLoad = load i32, i32* %counter, align 4
  %LT = icmp slt i32 %AccessLoad, 100
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %counter, align 4
  %LT4 = icmp slt i32 %AccessLoad2, 10
  br i1 %LT4, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad5 = load i32, i32* %counter, align 4
  %Add = add i32 %AccessLoad5, 1
  store i32 %Add, i32* %counter, align 4
  br label %WhileCond

IfMerge:                                          ; preds = %WhileLoop
  %AccessLoad6 = load i32, i32* %sum, align 4
  %AccessLoad7 = load i32, i32* %counter, align 4
  %Add8 = add i32 %AccessLoad6, %AccessLoad7
  store i32 %Add8, i32* %sum, align 4
  %AccessLoad9 = load i32, i32* %counter, align 4
  %Add10 = add i32 %AccessLoad9, 1
  store i32 %Add10, i32* %counter, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad11 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad11
}
