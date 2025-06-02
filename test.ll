; ModuleID = 'module'
source_filename = "module"

@SETTING = global i32 3
@MAX_VALUE = global i32 10
@MIN_VALUE = global i32 5

define i32 @main() {
mainEntry:
  %current = alloca i32, align 4
  store i32 5, i32* %current, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge20, %mainEntry
  %AccessLoad1 = load i32, i32* %current, align 4
  %LE = icmp sle i32 %AccessLoad1, 10
  br i1 %LE, label %IfFalse, label %WhileMerge

IfFalse:                                          ; preds = %WhileCond
  %AccessLoad12 = load i32, i32* %current, align 4
  %Mod = srem i32 %AccessLoad12, 2
  %Eq13 = icmp eq i32 %Mod, 0
  br i1 %Eq13, label %IfTrue14, label %IfFalse17

IfTrue8:                                          ; No predecessors!
  %AccessLoad9 = load i32, i32* %result, align 4
  %AccessLoad10 = load i32, i32* %current, align 4
  %Mul = mul i32 %AccessLoad9, %AccessLoad10
  store i32 %Mul, i32* %result, align 4
  br label %IfMerge20

IfFalse11:                                        ; preds = <null operand!>

IfTrue14:                                         ; preds = %IfFalse
  %AccessLoad15 = load i32, i32* %result, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %result, align 4
  br label %IfMerge

IfFalse17:                                        ; preds = %IfFalse
  %AccessLoad18 = load i32, i32* %result, align 4
  %Mul19 = mul i32 %AccessLoad18, 2
  store i32 %Mul19, i32* %result, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse17, %IfTrue14
  br label %IfMerge20

IfMerge20:                                        ; preds = %IfMerge, %IfTrue8
  %AccessLoad22 = load i32, i32* %current, align 4
  %Add23 = add i32 %AccessLoad22, 1
  store i32 %Add23, i32* %current, align 4
  br label %WhileCond

IfMerge21:                                        ; preds = <null operand!>

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad24 = load i32, i32* %result, align 4
  ret i32 %AccessLoad24
}
