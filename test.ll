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

WhileCond:                                        ; preds = %IfMerge25, %mainEntry
  %AccessLoad = load i32, i32* %current_num, align 4
  %LT = icmp slt i32 %AccessLoad, 50
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  %divisor = alloca i32, align 4
  store i32 2, i32* %divisor, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %WhileCond
  br label %WhileCond28

WhileCond2:                                       ; preds = %IfFalse, %WhileLoop
  %AccessLoad3 = load i32, i32* %divisor, align 4
  %AccessLoad4 = load i32, i32* %divisor, align 4
  %mul = mul nsw i32 %AccessLoad3, %AccessLoad4
  %AccessLoad5 = load i32, i32* %current_num, align 4
  %LE = icmp sle i32 %mul, %AccessLoad5
  br i1 %LE, label %WhileLoop6, label %WhileMerge7

WhileLoop6:                                       ; preds = %WhileCond2
  %AccessLoad8 = load i32, i32* %current_num, align 4
  %AccessLoad9 = load i32, i32* %divisor, align 4
  %rem = srem i32 %AccessLoad8, %AccessLoad9
  %Eq = icmp eq i32 %rem, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

WhileMerge7:                                      ; preds = %IfTrue, %WhileCond2
  %AccessLoad11 = load i32, i32* %is_prime, align 4
  %Eq12 = icmp eq i32 %AccessLoad11, 1
  br i1 %Eq12, label %IfTrue13, label %IfFalse23

IfTrue:                                           ; preds = %WhileLoop6
  store i32 0, i32* %is_prime, align 4
  br label %WhileMerge7

IfFalse:                                          ; preds = %WhileLoop6
  %AccessLoad10 = load i32, i32* %divisor, align 4
  %add = add nsw i32 %AccessLoad10, 1
  store i32 %add, i32* %divisor, align 4
  br label %WhileCond2

IfTrue13:                                         ; preds = %WhileMerge7
  %AccessLoad14 = load i32, i32* %total_primes, align 4
  %AccessLoad15 = load i32, i32* %current_num, align 4
  %add16 = add nsw i32 %AccessLoad14, %AccessLoad15
  store i32 %add16, i32* %total_primes, align 4
  %AccessLoad17 = load i32, i32* %current_num, align 4
  %GT = icmp sgt i32 %AccessLoad17, 10
  br i1 %GT, label %IfTrue18, label %IfFalse21

IfTrue18:                                         ; preds = %IfTrue13
  %AccessLoad19 = load i32, i32* %prime_counter, align 4
  %add20 = add nsw i32 %AccessLoad19, 1
  store i32 %add20, i32* %prime_counter, align 4
  br label %IfMerge22

IfFalse21:                                        ; preds = %IfTrue13
  br label %IfMerge22

IfMerge22:                                        ; preds = %IfFalse21, %IfTrue18
  br label %IfMerge25

IfFalse23:                                        ; preds = %WhileMerge7
  %AccessLoad24 = load i32, i32* %prime_counter, align 4
  %sub = sub nsw i32 %AccessLoad24, 1
  store i32 %sub, i32* %prime_counter, align 4
  br label %IfMerge25

IfMerge25:                                        ; preds = %IfFalse23, %IfMerge22
  %AccessLoad26 = load i32, i32* %current_num, align 4
  %add27 = add nsw i32 %AccessLoad26, 1
  store i32 %add27, i32* %current_num, align 4
  br label %WhileCond

WhileCond28:                                      ; preds = %IfMerge44, %WhileMerge
  %AccessLoad29 = load i32, i32* %fib_count, align 4
  %LT30 = icmp slt i32 %AccessLoad29, 15
  br i1 %LT30, label %WhileLoop31, label %WhileMerge32

WhileLoop31:                                      ; preds = %WhileCond28
  %AccessLoad33 = load i32, i32* %fib_a, align 4
  %rem34 = srem i32 %AccessLoad33, 2
  %Eq35 = icmp eq i32 %rem34, 0
  br i1 %Eq35, label %IfTrue36, label %IfFalse40

WhileMerge32:                                     ; preds = %WhileCond28
  br label %WhileCond52

IfTrue36:                                         ; preds = %WhileLoop31
  %AccessLoad37 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad38 = load i32, i32* %fib_a, align 4
  %add39 = add nsw i32 %AccessLoad37, %AccessLoad38
  store i32 %add39, i32* %even_fib_sum, align 4
  br label %IfMerge44

IfFalse40:                                        ; preds = %WhileLoop31
  %AccessLoad41 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad42 = load i32, i32* %fib_a, align 4
  %div = sdiv i32 %AccessLoad42, 2
  %sub43 = sub nsw i32 %AccessLoad41, %div
  store i32 %sub43, i32* %even_fib_sum, align 4
  br label %IfMerge44

IfMerge44:                                        ; preds = %IfFalse40, %IfTrue36
  %AccessLoad45 = load i32, i32* %fib_a, align 4
  %AccessLoad46 = load i32, i32* %fib_b, align 4
  %add47 = add nsw i32 %AccessLoad45, %AccessLoad46
  store i32 %add47, i32* %fib_temp, align 4
  %AccessLoad48 = load i32, i32* %fib_b, align 4
  store i32 %AccessLoad48, i32* %fib_a, align 4
  %AccessLoad49 = load i32, i32* %fib_temp, align 4
  store i32 %AccessLoad49, i32* %fib_b, align 4
  %AccessLoad50 = load i32, i32* %fib_count, align 4
  %add51 = add nsw i32 %AccessLoad50, 1
  store i32 %add51, i32* %fib_count, align 4
  br label %WhileCond28

WhileCond52:                                      ; preds = %IfMerge70, %WhileMerge32
  %AccessLoad53 = load i32, i32* %fact_counter, align 4
  %LE55 = icmp sle i32 %AccessLoad53, 5
  br i1 %LE55, label %WhileLoop56, label %WhileMerge57

WhileLoop56:                                      ; preds = %WhileCond52
  %AccessLoad58 = load i32, i32* %factorial, align 4
  %AccessLoad59 = load i32, i32* %fact_counter, align 4
  %mul60 = mul nsw i32 %AccessLoad58, %AccessLoad59
  store i32 %mul60, i32* %factorial, align 4
  %AccessLoad61 = load i32, i32* %fact_counter, align 4
  %rem62 = srem i32 %AccessLoad61, 2
  %Eq63 = icmp eq i32 %rem62, 0
  br i1 %Eq63, label %IfTrue64, label %IfFalse67

WhileMerge57:                                     ; preds = %WhileCond52
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %AccessLoad71 = load i32, i32* %total_primes, align 4
  %AccessLoad72 = load i32, i32* %even_fib_sum, align 4
  %GT73 = icmp sgt i32 %AccessLoad71, %AccessLoad72
  br i1 %GT73, label %IfTrue74, label %IfFalse78

IfTrue64:                                         ; preds = %WhileLoop56
  %AccessLoad65 = load i32, i32* %fact_counter, align 4
  %add66 = add nsw i32 %AccessLoad65, 2
  store i32 %add66, i32* %fact_counter, align 4
  br label %IfMerge70

IfFalse67:                                        ; preds = %WhileLoop56
  %AccessLoad68 = load i32, i32* %fact_counter, align 4
  %add69 = add nsw i32 %AccessLoad68, 1
  store i32 %add69, i32* %fact_counter, align 4
  br label %IfMerge70

IfMerge70:                                        ; preds = %IfFalse67, %IfTrue64
  br label %WhileCond52

IfTrue74:                                         ; preds = %WhileMerge57
  %AccessLoad75 = load i32, i32* %factorial, align 4
  %AccessLoad76 = load i32, i32* %prime_counter, align 4
  %sub77 = sub nsw i32 %AccessLoad75, %AccessLoad76
  store i32 %sub77, i32* %final_result, align 4
  br label %IfMerge90

IfFalse78:                                        ; preds = %WhileMerge57
  %AccessLoad79 = load i32, i32* %total_primes, align 4
  %AccessLoad80 = load i32, i32* %even_fib_sum, align 4
  %LT81 = icmp slt i32 %AccessLoad79, %AccessLoad80
  br i1 %LT81, label %IfTrue82, label %IfFalse86

IfTrue82:                                         ; preds = %IfFalse78
  %AccessLoad83 = load i32, i32* %factorial, align 4
  %AccessLoad84 = load i32, i32* %prime_counter, align 4
  %add85 = add nsw i32 %AccessLoad83, %AccessLoad84
  store i32 %add85, i32* %final_result, align 4
  br label %IfMerge89

IfFalse86:                                        ; preds = %IfFalse78
  %AccessLoad87 = load i32, i32* %prime_counter, align 4
  %mul88 = mul nsw i32 %AccessLoad87, 2
  store i32 %mul88, i32* %final_result, align 4
  br label %IfMerge89

IfMerge89:                                        ; preds = %IfFalse86, %IfTrue82
  br label %IfMerge90

IfMerge90:                                        ; preds = %IfMerge89, %IfTrue74
  br label %WhileCond91

WhileCond91:                                      ; preds = %IfMerge113, %IfMerge90
  %AccessLoad92 = load i32, i32* %final_result, align 4
  %GT93 = icmp sgt i32 %AccessLoad92, 0
  br i1 %GT93, label %WhileLoop94, label %WhileMerge95

WhileLoop94:                                      ; preds = %WhileCond91
  %AccessLoad96 = load i32, i32* %final_result, align 4
  %rem97 = srem i32 %AccessLoad96, 3
  %Eq98 = icmp eq i32 %rem97, 0
  br i1 %Eq98, label %IfTrue99, label %IfFalse102

WhileMerge95:                                     ; preds = %WhileCond91
  %AccessLoad114 = load i32, i32* %final_result, align 4
  ret i32 %AccessLoad114

IfTrue99:                                         ; preds = %WhileLoop94
  %AccessLoad100 = load i32, i32* %final_result, align 4
  %div101 = sdiv i32 %AccessLoad100, 2
  store i32 %div101, i32* %final_result, align 4
  br label %IfMerge113

IfFalse102:                                       ; preds = %WhileLoop94
  %AccessLoad103 = load i32, i32* %final_result, align 4
  %rem104 = srem i32 %AccessLoad103, 4
  %Eq105 = icmp eq i32 %rem104, 1
  br i1 %Eq105, label %IfTrue106, label %IfFalse109

IfTrue106:                                        ; preds = %IfFalse102
  %AccessLoad107 = load i32, i32* %final_result, align 4
  %sub108 = sub nsw i32 %AccessLoad107, 5
  store i32 %sub108, i32* %final_result, align 4
  br label %IfMerge112

IfFalse109:                                       ; preds = %IfFalse102
  %AccessLoad110 = load i32, i32* %final_result, align 4
  %sub111 = sub nsw i32 %AccessLoad110, 1
  store i32 %sub111, i32* %final_result, align 4
  br label %IfMerge112

IfMerge112:                                       ; preds = %IfFalse109, %IfTrue106
  br label %IfMerge113

IfMerge113:                                       ; preds = %IfMerge112, %IfTrue99
  br label %WhileCond91
}
