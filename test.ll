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

WhileCond:                                        ; preds = %IfMerge27, %mainEntry
  %AccessLoad = load i32, i32* %current_num, align 4
  %cmp = icmp slt i32 %AccessLoad, 50
  br i1 %cmp, label %WhileLoop, label %WhileMerge30

WhileLoop:                                        ; preds = %WhileCond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  %divisor = alloca i32, align 4
  store i32 2, i32* %divisor, align 4
  br label %WhileCond2

WhileCond2:                                       ; preds = %IfFalse, %WhileLoop
  %AccessLoad3 = load i32, i32* %divisor, align 4
  %AccessLoad4 = load i32, i32* %divisor, align 4
  %mul = mul nsw i32 %AccessLoad3, %AccessLoad4
  %AccessLoad5 = load i32, i32* %current_num, align 4
  %cmp6 = icmp sle i32 %mul, %AccessLoad5
  br i1 %cmp6, label %WhileLoop7, label %WhileMerge

WhileLoop7:                                       ; preds = %WhileCond2
  %AccessLoad8 = load i32, i32* %current_num, align 4
  %AccessLoad9 = load i32, i32* %divisor, align 4
  %rem = srem i32 %AccessLoad8, %AccessLoad9
  %cmp10 = icmp eq i32 %rem, 0
  br i1 %cmp10, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop7
  store i32 0, i32* %is_prime, align 4
  br label %WhileMerge

IfFalse:                                          ; preds = %WhileLoop7
  %AccessLoad11 = load i32, i32* %divisor, align 4
  %add = add nsw i32 %AccessLoad11, 1
  store i32 %add, i32* %divisor, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %IfTrue, %WhileCond2
  %AccessLoad12 = load i32, i32* %is_prime, align 4
  %cmp13 = icmp eq i32 %AccessLoad12, 1
  br i1 %cmp13, label %IfTrue14, label %IfFalse25

IfTrue14:                                         ; preds = %WhileMerge
  %AccessLoad15 = load i32, i32* %total_primes, align 4
  %AccessLoad16 = load i32, i32* %current_num, align 4
  %add17 = add nsw i32 %AccessLoad15, %AccessLoad16
  store i32 %add17, i32* %total_primes, align 4
  %AccessLoad18 = load i32, i32* %current_num, align 4
  %cmp19 = icmp sgt i32 %AccessLoad18, 10
  br i1 %cmp19, label %IfTrue20, label %IfFalse23

IfTrue20:                                         ; preds = %IfTrue14
  %AccessLoad21 = load i32, i32* %prime_counter, align 4
  %add22 = add nsw i32 %AccessLoad21, 1
  store i32 %add22, i32* %prime_counter, align 4
  br label %IfMerge24

IfFalse23:                                        ; preds = %IfTrue14
  br label %IfMerge24

IfMerge24:                                        ; preds = %IfFalse23, %IfTrue20
  br label %IfMerge27

IfFalse25:                                        ; preds = %WhileMerge
  %AccessLoad26 = load i32, i32* %prime_counter, align 4
  %sub = sub nsw i32 %AccessLoad26, 1
  store i32 %sub, i32* %prime_counter, align 4
  br label %IfMerge27

IfMerge27:                                        ; preds = %IfFalse25, %IfMerge24
  %AccessLoad28 = load i32, i32* %current_num, align 4
  %add29 = add nsw i32 %AccessLoad28, 1
  store i32 %add29, i32* %current_num, align 4
  br label %WhileCond

WhileMerge30:                                     ; preds = %WhileCond
  br label %WhileCond31

WhileCond31:                                      ; preds = %IfMerge46, %WhileMerge30
  %AccessLoad32 = load i32, i32* %fib_count, align 4
  %cmp33 = icmp slt i32 %AccessLoad32, 15
  br i1 %cmp33, label %WhileLoop34, label %WhileMerge54

WhileLoop34:                                      ; preds = %WhileCond31
  %AccessLoad35 = load i32, i32* %fib_a, align 4
  %rem36 = srem i32 %AccessLoad35, 2
  %cmp37 = icmp eq i32 %rem36, 0
  br i1 %cmp37, label %IfTrue38, label %IfFalse42

IfTrue38:                                         ; preds = %WhileLoop34
  %AccessLoad39 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad40 = load i32, i32* %fib_a, align 4
  %add41 = add nsw i32 %AccessLoad39, %AccessLoad40
  store i32 %add41, i32* %even_fib_sum, align 4
  br label %IfMerge46

IfFalse42:                                        ; preds = %WhileLoop34
  %AccessLoad43 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad44 = load i32, i32* %fib_a, align 4
  %div = sdiv i32 %AccessLoad44, 2
  %sub45 = sub nsw i32 %AccessLoad43, %div
  store i32 %sub45, i32* %even_fib_sum, align 4
  br label %IfMerge46

IfMerge46:                                        ; preds = %IfFalse42, %IfTrue38
  %AccessLoad47 = load i32, i32* %fib_a, align 4
  %AccessLoad48 = load i32, i32* %fib_b, align 4
  %add49 = add nsw i32 %AccessLoad47, %AccessLoad48
  store i32 %add49, i32* %fib_temp, align 4
  %AccessLoad50 = load i32, i32* %fib_b, align 4
  store i32 %AccessLoad50, i32* %fib_a, align 4
  %AccessLoad51 = load i32, i32* %fib_temp, align 4
  store i32 %AccessLoad51, i32* %fib_b, align 4
  %AccessLoad52 = load i32, i32* %fib_count, align 4
  %add53 = add nsw i32 %AccessLoad52, 1
  store i32 %add53, i32* %fib_count, align 4
  br label %WhileCond31

WhileMerge54:                                     ; preds = %WhileCond31
  br label %WhileCond55

WhileCond55:                                      ; preds = %IfMerge72, %WhileMerge54
  %AccessLoad56 = load i32, i32* %fact_counter, align 4
  %cmp58 = icmp sle i32 %AccessLoad56, 5
  br i1 %cmp58, label %WhileLoop59, label %WhileMerge73

WhileLoop59:                                      ; preds = %WhileCond55
  %AccessLoad60 = load i32, i32* %factorial, align 4
  %AccessLoad61 = load i32, i32* %fact_counter, align 4
  %mul62 = mul nsw i32 %AccessLoad60, %AccessLoad61
  store i32 %mul62, i32* %factorial, align 4
  %AccessLoad63 = load i32, i32* %fact_counter, align 4
  %rem64 = srem i32 %AccessLoad63, 2
  %cmp65 = icmp eq i32 %rem64, 0
  br i1 %cmp65, label %IfTrue66, label %IfFalse69

IfTrue66:                                         ; preds = %WhileLoop59
  %AccessLoad67 = load i32, i32* %fact_counter, align 4
  %add68 = add nsw i32 %AccessLoad67, 2
  store i32 %add68, i32* %fact_counter, align 4
  br label %IfMerge72

IfFalse69:                                        ; preds = %WhileLoop59
  %AccessLoad70 = load i32, i32* %fact_counter, align 4
  %add71 = add nsw i32 %AccessLoad70, 1
  store i32 %add71, i32* %fact_counter, align 4
  br label %IfMerge72

IfMerge72:                                        ; preds = %IfFalse69, %IfTrue66
  br label %WhileCond55

WhileMerge73:                                     ; preds = %WhileCond55
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %AccessLoad74 = load i32, i32* %total_primes, align 4
  %AccessLoad75 = load i32, i32* %even_fib_sum, align 4
  %cmp76 = icmp sgt i32 %AccessLoad74, %AccessLoad75
  br i1 %cmp76, label %IfTrue77, label %IfFalse81

IfTrue77:                                         ; preds = %WhileMerge73
  %AccessLoad78 = load i32, i32* %factorial, align 4
  %AccessLoad79 = load i32, i32* %prime_counter, align 4
  %sub80 = sub nsw i32 %AccessLoad78, %AccessLoad79
  store i32 %sub80, i32* %final_result, align 4
  br label %IfMerge93

IfFalse81:                                        ; preds = %WhileMerge73
  %AccessLoad82 = load i32, i32* %total_primes, align 4
  %AccessLoad83 = load i32, i32* %even_fib_sum, align 4
  %cmp84 = icmp slt i32 %AccessLoad82, %AccessLoad83
  br i1 %cmp84, label %IfTrue85, label %IfFalse89

IfTrue85:                                         ; preds = %IfFalse81
  %AccessLoad86 = load i32, i32* %factorial, align 4
  %AccessLoad87 = load i32, i32* %prime_counter, align 4
  %add88 = add nsw i32 %AccessLoad86, %AccessLoad87
  store i32 %add88, i32* %final_result, align 4
  br label %IfMerge92

IfFalse89:                                        ; preds = %IfFalse81
  %AccessLoad90 = load i32, i32* %prime_counter, align 4
  %mul91 = mul nsw i32 %AccessLoad90, 2
  store i32 %mul91, i32* %final_result, align 4
  br label %IfMerge92

IfMerge92:                                        ; preds = %IfFalse89, %IfTrue85
  br label %IfMerge93

IfMerge93:                                        ; preds = %IfMerge92, %IfTrue77
  br label %WhileCond94

WhileCond94:                                      ; preds = %IfMerge115, %IfMerge93
  %AccessLoad95 = load i32, i32* %final_result, align 4
  %cmp96 = icmp sgt i32 %AccessLoad95, 0
  br i1 %cmp96, label %WhileLoop97, label %WhileMerge116

WhileLoop97:                                      ; preds = %WhileCond94
  %AccessLoad98 = load i32, i32* %final_result, align 4
  %rem99 = srem i32 %AccessLoad98, 3
  %cmp100 = icmp eq i32 %rem99, 0
  br i1 %cmp100, label %IfTrue101, label %IfFalse104

IfTrue101:                                        ; preds = %WhileLoop97
  %AccessLoad102 = load i32, i32* %final_result, align 4
  %div103 = sdiv i32 %AccessLoad102, 2
  store i32 %div103, i32* %final_result, align 4
  br label %IfMerge115

IfFalse104:                                       ; preds = %WhileLoop97
  %AccessLoad105 = load i32, i32* %final_result, align 4
  %rem106 = srem i32 %AccessLoad105, 4
  %cmp107 = icmp eq i32 %rem106, 1
  br i1 %cmp107, label %IfTrue108, label %IfFalse111

IfTrue108:                                        ; preds = %IfFalse104
  %AccessLoad109 = load i32, i32* %final_result, align 4
  %sub110 = sub nsw i32 %AccessLoad109, 5
  store i32 %sub110, i32* %final_result, align 4
  br label %IfMerge114

IfFalse111:                                       ; preds = %IfFalse104
  %AccessLoad112 = load i32, i32* %final_result, align 4
  %sub113 = sub nsw i32 %AccessLoad112, 1
  store i32 %sub113, i32* %final_result, align 4
  br label %IfMerge114

IfMerge114:                                       ; preds = %IfFalse111, %IfTrue108
  br label %IfMerge115

IfMerge115:                                       ; preds = %IfMerge114, %IfTrue101
  br label %WhileCond94

WhileMerge116:                                    ; preds = %WhileCond94
  %AccessLoad117 = load i32, i32* %final_result, align 4
  ret i32 %AccessLoad117
}
