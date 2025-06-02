; ModuleID = 'module'
source_filename = "module"

@BASE = global i32 5
@MULTIPLIER = global i32 3
@MAX_VAL = global i32 30

define i32 @main() {
mainEntry:
  %product = alloca i32, align 4
  store i32 1, i32* %product, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  %done = alloca i32, align 4
  store i32 0, i32* %done, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfFalse9, %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %done, align 4
  %tobool = icmp ne i32 %AccessLoad, 0
  br i1 %tobool, label %WhileMerge, label %WhileLoop

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %product, align 4
  %Mul = mul i32 %AccessLoad1, 3
  store i32 %Mul, i32* %product, align 4
  %AccessLoad3 = load i32, i32* %count, align 4
  %Add = add i32 %AccessLoad3, 1
  store i32 %Add, i32* %count, align 4
  %AccessLoad4 = load i32, i32* %product, align 4
  %GE = icmp sge i32 %AccessLoad4, 30
  br i1 %GE, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop
  store i32 1, i32* %done, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %WhileLoop, %IfTrue
  %AccessLoad6 = load i32, i32* %product, align 4
  %LT = icmp slt i32 %AccessLoad6, 30
  br i1 %LT, label %WhileCond, label %IfFalse9

IfFalse9:                                         ; preds = %IfMerge
  store i32 1, i32* %done, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %final_result = alloca i32, align 4
  %AccessLoad11 = load i32, i32* %count, align 4
  %Mul13 = mul i32 %AccessLoad11, 5
  store i32 %Mul13, i32* %final_result, align 4
  %AccessLoad14 = load i32, i32* %final_result, align 4
  ret i32 %AccessLoad14
}
