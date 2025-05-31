; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %prime_counter = alloca i32, align 4
  store i32 0, i32* %prime_counter, align 4
  %current_num = alloca i32, align 4
  store i32 2, i32* %current_num, align 4
  %total_primes = alloca i32, align 4
  store i32 0, i32* %total_primes, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge24, %mainEntry
  %AccessLoad = load i32, i32* %current_num, align 4
  %LT = icmp slt i32 %AccessLoad, 50
  br i1 %LT, label %WhileLoop, label %WhileMerge27

WhileLoop:                                        ; preds = %WhileCond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  %divisor = alloca i32, align 4
  store i32 2, i32* %divisor, align 4
  br label %WhileCond2

WhileCond2:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad3 = load i32, i32* %divisor, align 4
  %AccessLoad4 = load i32, i32* %divisor, align 4
  %Mul = mul i32 %AccessLoad3, %AccessLoad4
  %AccessLoad5 = load i32, i32* %current_num, align 4
  %LE = icmp sle i32 %Mul, %AccessLoad5
  br i1 %LE, label %WhileLoop6, label %WhileMerge

WhileLoop6:                                       ; preds = %WhileCond2
  %AccessLoad7 = load i32, i32* %current_num, align 4
  %AccessLoad8 = load i32, i32* %divisor, align 4
  %Mod = srem i32 %AccessLoad7, %AccessLoad8
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop6
  store i32 0, i32* %is_prime, align 4
  br label %WhileMerge

IfMerge:                                          ; preds = %WhileLoop6, %IfFalse
  %AccessLoad9 = load i32, i32* %divisor, align 4
  %Add = add i32 %AccessLoad9, 1
  store i32 %Add, i32* %divisor, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %IfTrue, %WhileCond2
  %AccessLoad10 = load i32, i32* %is_prime, align 4
  %Eq11 = icmp eq i32 %AccessLoad10, 1
  br i1 %Eq11, label %IfTrue12, label %IfFalse22

IfTrue12:                                         ; preds = %WhileMerge
  %AccessLoad13 = load i32, i32* %total_primes, align 4
  %AccessLoad14 = load i32, i32* %current_num, align 4
  %Add15 = add i32 %AccessLoad13, %AccessLoad14
  store i32 %Add15, i32* %total_primes, align 4
  %AccessLoad16 = load i32, i32* %current_num, align 4
  %GT = icmp sgt i32 %AccessLoad16, 10
  br i1 %GT, label %IfTrue17, label %IfMerge21

IfTrue17:                                         ; preds = %IfTrue12
  %AccessLoad18 = load i32, i32* %prime_counter, align 4
  %Add19 = add i32 %AccessLoad18, 1
  store i32 %Add19, i32* %prime_counter, align 4
  br label %IfMerge21

IfMerge21:                                        ; preds = %IfTrue12, %IfFalse20, %IfTrue17
  br label %IfMerge24

IfFalse22:                                        ; preds = %WhileMerge
  %AccessLoad23 = load i32, i32* %prime_counter, align 4
  %Sub = sub i32 %AccessLoad23, 1
  store i32 %Sub, i32* %prime_counter, align 4
  br label %IfMerge24

IfMerge24:                                        ; preds = %IfFalse22, %IfMerge21
  %AccessLoad25 = load i32, i32* %current_num, align 4
  %Add26 = add i32 %AccessLoad25, 1
  store i32 %Add26, i32* %current_num, align 4
  br label %WhileCond

WhileMerge27:                                     ; preds = %WhileCond
  %AccessLoad28 = load i32, i32* %current_num, align 4
  ret i32 %AccessLoad28
}
