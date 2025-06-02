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

WhileCond:                                        ; preds = %IfMerge21, %mainEntry
  %AccessLoad1 = load i32, i32* %current, align 4
  %LE = icmp sle i32 %AccessLoad1, 10
  br i1 %LE, label %IfFalse11, label %WhileMerge

WhileLoop:                                        ; No predecessors!

IfTrue:                                           ; No predecessors!
  %AccessLoad4 = load i32, i32* %result, align 4
  %AccessLoad5 = load i32, i32* %current, align 4
  %Add = add i32 %AccessLoad4, %AccessLoad5
  store i32 %Add, i32* %result, align 4
  br label %IfMerge21

IfFalse:                                          ; No predecessors!

IfTrue8:                                          ; No predecessors!
  %AccessLoad9 = load i32, i32* %result, align 4
  %AccessLoad10 = load i32, i32* %current, align 4
  %Mul = mul i32 %AccessLoad9, %AccessLoad10
  store i32 %Mul, i32* %result, align 4
  br label %IfMerge21

IfFalse11:                                        ; preds = %WhileCond
  %AccessLoad12 = load i32, i32* %current, align 4
  %Mod = srem i32 %AccessLoad12, 2
  %Eq13 = icmp eq i32 %Mod, 0
  br i1 %Eq13, label %IfTrue14, label %IfFalse17

IfTrue14:                                         ; preds = %IfFalse11
  %AccessLoad15 = load i32, i32* %result, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %result, align 4
  br label %IfMerge21

IfFalse17:                                        ; preds = %IfFalse11
  %AccessLoad18 = load i32, i32* %result, align 4
  %Mul19 = mul i32 %AccessLoad18, 2
  store i32 %Mul19, i32* %result, align 4
  br label %IfMerge21

IfMerge:                                          ; No predecessors!

IfMerge20:                                        ; No predecessors!

IfMerge21:                                        ; preds = %IfTrue8, %IfFalse17, %IfTrue14, %IfTrue
  %AccessLoad22 = load i32, i32* %current, align 4
  %Add23 = add i32 %AccessLoad22, 1
  store i32 %Add23, i32* %current, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad24 = load i32, i32* %result, align 4
  ret i32 %AccessLoad24
}
