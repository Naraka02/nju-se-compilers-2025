; ModuleID = 'module'
source_filename = "module"

@SETTING = global i32 3
@MAX_VALUE = global i32 10
@MIN_VALUE = global i32 5

define i32 @main() {
mainEntry:
  %operation = alloca i32, align 4
  store i32 0, i32* %operation, align 4
  %current = alloca i32, align 4
  %AccessLoad = load i32, i32* @MIN_VALUE, align 4
  store i32 %AccessLoad, i32* %current, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge21, %mainEntry
  %AccessLoad1 = load i32, i32* %current, align 4
  %AccessLoad2 = load i32, i32* @MAX_VALUE, align 4
  %LE = icmp sle i32 %AccessLoad1, %AccessLoad2
  br i1 %LE, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* @SETTING, align 4
  %Eq = icmp eq i32 %AccessLoad3, 1
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad4 = load i32, i32* %result, align 4
  %AccessLoad5 = load i32, i32* %current, align 4
  %Add = add i32 %AccessLoad4, %AccessLoad5
  store i32 %Add, i32* %result, align 4
  br label %IfMerge21

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad6 = load i32, i32* @SETTING, align 4
  %Eq7 = icmp eq i32 %AccessLoad6, 2
  br i1 %Eq7, label %IfTrue8, label %IfFalse11

IfTrue8:                                          ; preds = %IfFalse
  %AccessLoad9 = load i32, i32* %result, align 4
  %AccessLoad10 = load i32, i32* %current, align 4
  %Mul = mul i32 %AccessLoad9, %AccessLoad10
  store i32 %Mul, i32* %result, align 4
  br label %IfMerge20

IfFalse11:                                        ; preds = %IfFalse
  %AccessLoad12 = load i32, i32* %current, align 4
  %Mod = srem i32 %AccessLoad12, 2
  %Eq13 = icmp eq i32 %Mod, 0
  br i1 %Eq13, label %IfTrue14, label %IfFalse17

IfTrue14:                                         ; preds = %IfFalse11
  %AccessLoad15 = load i32, i32* %result, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %result, align 4
  br label %IfMerge

IfFalse17:                                        ; preds = %IfFalse11
  %AccessLoad18 = load i32, i32* %result, align 4
  %Mul19 = mul i32 %AccessLoad18, 2
  store i32 %Mul19, i32* %result, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse17, %IfTrue14
  br label %IfMerge20

IfMerge20:                                        ; preds = %IfMerge, %IfTrue8
  br label %IfMerge21

IfMerge21:                                        ; preds = %IfMerge20, %IfTrue
  %AccessLoad22 = load i32, i32* %current, align 4
  %Add23 = add i32 %AccessLoad22, 1
  store i32 %Add23, i32* %current, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad24 = load i32, i32* %result, align 4
  ret i32 %AccessLoad24
}
