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
  %fib_a = alloca i32, align 4
  store i32 0, i32* %fib_a, align 4
  %fib_b = alloca i32, align 4
  store i32 1, i32* %fib_b, align 4
  %fib_temp = alloca i32, align 4
  store i32 0, i32* %fib_temp, align 4
  %fib_count = alloca i32, align 4
  store i32 1, i32* %fib_count, align 4
  %even_fib_sum = alloca i32, align 4
  store i32 0, i32* %even_fib_sum, align 4
  %factorial = alloca i32, align 4
  store i32 1, i32* %factorial, align 4
  %fact_counter = alloca i32, align 4
  store i32 1, i32* %fact_counter, align 4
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
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop6
  store i32 0, i32* %is_prime, align 4
  br label %WhileMerge

IfFalse:                                          ; preds = %WhileLoop6
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse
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
  br i1 %GT, label %IfTrue17, label %IfFalse20

IfTrue17:                                         ; preds = %IfTrue12
  %AccessLoad18 = load i32, i32* %prime_counter, align 4
  %Add19 = add i32 %AccessLoad18, 1
  store i32 %Add19, i32* %prime_counter, align 4
  br label %IfMerge21

IfFalse20:                                        ; preds = %IfTrue12
  br label %IfMerge21

IfMerge21:                                        ; preds = %IfFalse20, %IfTrue17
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
  br label %WhileCond28

WhileCond28:                                      ; preds = %IfMerge43, %WhileMerge27
  %AccessLoad29 = load i32, i32* %fib_count, align 4
  %LT30 = icmp slt i32 %AccessLoad29, 15
  br i1 %LT30, label %WhileLoop31, label %WhileMerge51

WhileLoop31:                                      ; preds = %WhileCond28
  %AccessLoad32 = load i32, i32* %fib_a, align 4
  %Mod33 = srem i32 %AccessLoad32, 2
  %Eq34 = icmp eq i32 %Mod33, 0
  br i1 %Eq34, label %IfTrue35, label %IfFalse39

IfTrue35:                                         ; preds = %WhileLoop31
  %AccessLoad36 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad37 = load i32, i32* %fib_a, align 4
  %Add38 = add i32 %AccessLoad36, %AccessLoad37
  store i32 %Add38, i32* %even_fib_sum, align 4
  br label %IfMerge43

IfFalse39:                                        ; preds = %WhileLoop31
  %AccessLoad40 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad41 = load i32, i32* %fib_a, align 4
  %Div = sdiv i32 %AccessLoad41, 2
  %Sub42 = sub i32 %AccessLoad40, %Div
  store i32 %Sub42, i32* %even_fib_sum, align 4
  br label %IfMerge43

IfMerge43:                                        ; preds = %IfFalse39, %IfTrue35
  %AccessLoad44 = load i32, i32* %fib_a, align 4
  %AccessLoad45 = load i32, i32* %fib_b, align 4
  %Add46 = add i32 %AccessLoad44, %AccessLoad45
  store i32 %Add46, i32* %fib_temp, align 4
  %AccessLoad47 = load i32, i32* %fib_b, align 4
  store i32 %AccessLoad47, i32* %fib_a, align 4
  %AccessLoad48 = load i32, i32* %fib_temp, align 4
  store i32 %AccessLoad48, i32* %fib_b, align 4
  %AccessLoad49 = load i32, i32* %fib_count, align 4
  %Add50 = add i32 %AccessLoad49, 1
  store i32 %Add50, i32* %fib_count, align 4
  br label %WhileCond28

WhileMerge51:                                     ; preds = %WhileCond28
  br label %WhileCond52

WhileCond52:                                      ; preds = %IfMerge69, %WhileMerge51
  %AccessLoad53 = load i32, i32* %fact_counter, align 4
  %LE55 = icmp sle i32 %AccessLoad53, 5
  br i1 %LE55, label %WhileLoop56, label %WhileMerge70

WhileLoop56:                                      ; preds = %WhileCond52
  %AccessLoad57 = load i32, i32* %factorial, align 4
  %AccessLoad58 = load i32, i32* %fact_counter, align 4
  %Mul59 = mul i32 %AccessLoad57, %AccessLoad58
  store i32 %Mul59, i32* %factorial, align 4
  %AccessLoad60 = load i32, i32* %fact_counter, align 4
  %Mod61 = srem i32 %AccessLoad60, 2
  %Eq62 = icmp eq i32 %Mod61, 0
  br i1 %Eq62, label %IfTrue63, label %IfFalse66

IfTrue63:                                         ; preds = %WhileLoop56
  %AccessLoad64 = load i32, i32* %fact_counter, align 4
  %Add65 = add i32 %AccessLoad64, 2
  store i32 %Add65, i32* %fact_counter, align 4
  br label %IfMerge69

IfFalse66:                                        ; preds = %WhileLoop56
  %AccessLoad67 = load i32, i32* %fact_counter, align 4
  %Add68 = add i32 %AccessLoad67, 1
  store i32 %Add68, i32* %fact_counter, align 4
  br label %IfMerge69

IfMerge69:                                        ; preds = %IfFalse66, %IfTrue63
  br label %WhileCond52

WhileMerge70:                                     ; preds = %WhileCond52
  ret i32 0
}
