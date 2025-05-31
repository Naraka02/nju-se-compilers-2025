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

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %current_num, align 4
  %LT = icmp slt i32 %AccessLoad, 50
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* %total_primes, align 4
  %AccessLoad4 = load i32, i32* %current_num, align 4
  %Add = add i32 %AccessLoad3, %AccessLoad4
  store i32 %Add, i32* %total_primes, align 4
  %AccessLoad5 = load i32, i32* %current_num, align 4
  %GT = icmp sgt i32 %AccessLoad5, 10
  br i1 %GT, label %IfTrue6, label %IfFalse

IfTrue6:                                          ; preds = %WhileLoop
  %AccessLoad7 = load i32, i32* %prime_counter, align 4
  %Add8 = add i32 %AccessLoad7, 1
  store i32 %Add8, i32* %prime_counter, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue6
  %AccessLoad12 = load i32, i32* %current_num, align 4
  %Add13 = add i32 %AccessLoad12, 1
  store i32 %Add13, i32* %current_num, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  br label %WhileCond14

WhileCond14:                                      ; preds = %IfMerge28, %WhileMerge
  %AccessLoad15 = load i32, i32* %fib_count, align 4
  %LT16 = icmp slt i32 %AccessLoad15, 15
  br i1 %LT16, label %WhileLoop17, label %WhileMerge36

WhileLoop17:                                      ; preds = %WhileCond14
  %AccessLoad18 = load i32, i32* %fib_a, align 4
  %Mod = srem i32 %AccessLoad18, 2
  %Eq19 = icmp eq i32 %Mod, 0
  br i1 %Eq19, label %IfTrue20, label %IfFalse24

IfTrue20:                                         ; preds = %WhileLoop17
  %AccessLoad21 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad22 = load i32, i32* %fib_a, align 4
  %Add23 = add i32 %AccessLoad21, %AccessLoad22
  store i32 %Add23, i32* %even_fib_sum, align 4
  br label %IfMerge28

IfFalse24:                                        ; preds = %WhileLoop17
  %AccessLoad25 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad26 = load i32, i32* %fib_a, align 4
  %Div = sdiv i32 %AccessLoad26, 2
  %Sub27 = sub i32 %AccessLoad25, %Div
  store i32 %Sub27, i32* %even_fib_sum, align 4
  br label %IfMerge28

IfMerge28:                                        ; preds = %IfFalse24, %IfTrue20
  %AccessLoad29 = load i32, i32* %fib_a, align 4
  %AccessLoad30 = load i32, i32* %fib_b, align 4
  %Add31 = add i32 %AccessLoad29, %AccessLoad30
  store i32 %Add31, i32* %fib_temp, align 4
  %AccessLoad32 = load i32, i32* %fib_b, align 4
  store i32 %AccessLoad32, i32* %fib_a, align 4
  %AccessLoad33 = load i32, i32* %fib_temp, align 4
  store i32 %AccessLoad33, i32* %fib_b, align 4
  %AccessLoad34 = load i32, i32* %fib_count, align 4
  %Add35 = add i32 %AccessLoad34, 1
  store i32 %Add35, i32* %fib_count, align 4
  br label %WhileCond14

WhileMerge36:                                     ; preds = %WhileCond14
  br label %WhileCond37

WhileCond37:                                      ; preds = %IfMerge52, %WhileMerge36
  %AccessLoad38 = load i32, i32* %fact_counter, align 4
  %LE = icmp sle i32 %AccessLoad38, 5
  br i1 %LE, label %WhileLoop40, label %WhileMerge53

WhileLoop40:                                      ; preds = %WhileCond37
  %AccessLoad41 = load i32, i32* %factorial, align 4
  %AccessLoad42 = load i32, i32* %fact_counter, align 4
  %Mul = mul i32 %AccessLoad41, %AccessLoad42
  store i32 %Mul, i32* %factorial, align 4
  %AccessLoad43 = load i32, i32* %fact_counter, align 4
  %Mod44 = srem i32 %AccessLoad43, 2
  %Eq45 = icmp eq i32 %Mod44, 0
  br i1 %Eq45, label %IfTrue46, label %IfFalse49

IfTrue46:                                         ; preds = %WhileLoop40
  %AccessLoad47 = load i32, i32* %fact_counter, align 4
  %Add48 = add i32 %AccessLoad47, 2
  store i32 %Add48, i32* %fact_counter, align 4
  br label %IfMerge52

IfFalse49:                                        ; preds = %WhileLoop40
  %AccessLoad50 = load i32, i32* %fact_counter, align 4
  %Add51 = add i32 %AccessLoad50, 1
  store i32 %Add51, i32* %fact_counter, align 4
  br label %IfMerge52

IfMerge52:                                        ; preds = %IfFalse49, %IfTrue46
  br label %WhileCond37

WhileMerge53:                                     ; preds = %WhileCond37
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %AccessLoad54 = load i32, i32* %total_primes, align 4
  %AccessLoad55 = load i32, i32* %even_fib_sum, align 4
  %GT56 = icmp sgt i32 %AccessLoad54, %AccessLoad55
  br i1 %GT56, label %IfTrue57, label %IfFalse61

IfTrue57:                                         ; preds = %WhileMerge53
  %AccessLoad58 = load i32, i32* %factorial, align 4
  %AccessLoad59 = load i32, i32* %prime_counter, align 4
  %Sub60 = sub i32 %AccessLoad58, %AccessLoad59
  store i32 %Sub60, i32* %final_result, align 4
  br label %IfMerge73

IfFalse61:                                        ; preds = %WhileMerge53
  %AccessLoad62 = load i32, i32* %total_primes, align 4
  %AccessLoad63 = load i32, i32* %even_fib_sum, align 4
  %LT64 = icmp slt i32 %AccessLoad62, %AccessLoad63
  br i1 %LT64, label %IfTrue65, label %IfFalse69

IfTrue65:                                         ; preds = %IfFalse61
  %AccessLoad66 = load i32, i32* %factorial, align 4
  %AccessLoad67 = load i32, i32* %prime_counter, align 4
  %Add68 = add i32 %AccessLoad66, %AccessLoad67
  store i32 %Add68, i32* %final_result, align 4
  br label %IfMerge72

IfFalse69:                                        ; preds = %IfFalse61
  %AccessLoad70 = load i32, i32* %prime_counter, align 4
  %Mul71 = mul i32 %AccessLoad70, 2
  store i32 %Mul71, i32* %final_result, align 4
  br label %IfMerge72

IfMerge72:                                        ; preds = %IfFalse69, %IfTrue65
  br label %IfMerge73

IfMerge73:                                        ; preds = %IfMerge72, %IfTrue57
  br label %WhileCond74

WhileCond74:                                      ; preds = %IfMerge95, %IfMerge73
  %AccessLoad75 = load i32, i32* %final_result, align 4
  %GT76 = icmp sgt i32 %AccessLoad75, 0
  br i1 %GT76, label %WhileLoop77, label %WhileMerge96

WhileLoop77:                                      ; preds = %WhileCond74
  %AccessLoad78 = load i32, i32* %final_result, align 4
  %Mod79 = srem i32 %AccessLoad78, 3
  %Eq80 = icmp eq i32 %Mod79, 0
  br i1 %Eq80, label %IfTrue81, label %IfFalse84

IfTrue81:                                         ; preds = %WhileLoop77
  %AccessLoad82 = load i32, i32* %final_result, align 4
  %Div83 = sdiv i32 %AccessLoad82, 2
  store i32 %Div83, i32* %final_result, align 4
  br label %IfMerge95

IfFalse84:                                        ; preds = %WhileLoop77
  %AccessLoad85 = load i32, i32* %final_result, align 4
  %Mod86 = srem i32 %AccessLoad85, 4
  %Eq87 = icmp eq i32 %Mod86, 1
  br i1 %Eq87, label %IfTrue88, label %IfFalse91

IfTrue88:                                         ; preds = %IfFalse84
  %AccessLoad89 = load i32, i32* %final_result, align 4
  %Sub90 = sub i32 %AccessLoad89, 5
  store i32 %Sub90, i32* %final_result, align 4
  br label %IfMerge94

IfFalse91:                                        ; preds = %IfFalse84
  %AccessLoad92 = load i32, i32* %final_result, align 4
  %Sub93 = sub i32 %AccessLoad92, 1
  store i32 %Sub93, i32* %final_result, align 4
  br label %IfMerge94

IfMerge94:                                        ; preds = %IfFalse91, %IfTrue88
  br label %IfMerge95

IfMerge95:                                        ; preds = %IfMerge94, %IfTrue81
  br label %WhileCond74

WhileMerge96:                                     ; preds = %WhileCond74
  %AccessLoad97 = load i32, i32* %final_result, align 4
  ret i32 %AccessLoad97
}
