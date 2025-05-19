; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %prime_counter = alloca i32, align 4
  store i32 0, i32* %prime_counter, align 4
  %current_num = alloca i32, align 4
  store i32 2, i32* %current_num, align 4
  %max_check = alloca i32, align 4
  store i32 50, i32* %max_check, align 4
  %total_primes = alloca i32, align 4
  store i32 0, i32* %total_primes, align 4
  %fib_a = alloca i32, align 4
  store i32 0, i32* %fib_a, align 4
  %fib_b = alloca i32, align 4
  store i32 1, i32* %fib_b, align 4
  %fib_temp = alloca i32, align 4
  %fib_count = alloca i32, align 4
  store i32 1, i32* %fib_count, align 4
  %even_fib_sum = alloca i32, align 4
  store i32 0, i32* %even_fib_sum, align 4
  %factorial = alloca i32, align 4
  store i32 1, i32* %factorial, align 4
  %fact_num = alloca i32, align 4
  store i32 5, i32* %fact_num, align 4
  %fact_counter = alloca i32, align 4
  store i32 1, i32* %fact_counter, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end27, %mainEntry
  %tmp_ = load i32, i32* %current_num, align 4
  %tmp_1 = load i32, i32* %max_check, align 4
  %cmp = icmp slt i32 %tmp_, %tmp_1
  br i1 %cmp, label %while.body, label %while.end30

while.body:                                       ; preds = %while.cond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  %divisor = alloca i32, align 4
  store i32 2, i32* %divisor, align 4
  br label %while.cond2

while.cond2:                                      ; preds = %if.end, %while.body
  %tmp_3 = load i32, i32* %divisor, align 4
  %tmp_4 = load i32, i32* %divisor, align 4
  %mul = mul nsw i32 %tmp_3, %tmp_4
  %tmp_5 = load i32, i32* %current_num, align 4
  %cmp6 = icmp sle i32 %mul, %tmp_5
  br i1 %cmp6, label %while.body7, label %while.end

while.body7:                                      ; preds = %while.cond2
  %tmp_8 = load i32, i32* %current_num, align 4
  %tmp_9 = load i32, i32* %divisor, align 4
  %rem = srem i32 %tmp_8, %tmp_9
  %cmp10 = icmp eq i32 %rem, 0
  br i1 %cmp10, label %if.then, label %if.else

if.then:                                          ; preds = %while.body7
  store i32 0, i32* %is_prime, align 4
  br label %while.end

if.else:                                          ; preds = %while.body7
  br label %if.end

if.end:                                           ; preds = %if.else
  %tmp_11 = load i32, i32* %divisor, align 4
  %add = add nsw i32 %tmp_11, 1
  store i32 %add, i32* %divisor, align 4
  br label %while.cond2

while.end:                                        ; preds = %if.then, %while.cond2
  %tmp_12 = load i32, i32* %is_prime, align 4
  %cmp13 = icmp eq i32 %tmp_12, 1
  br i1 %cmp13, label %if.then14, label %if.else25

if.then14:                                        ; preds = %while.end
  %tmp_15 = load i32, i32* %total_primes, align 4
  %tmp_16 = load i32, i32* %current_num, align 4
  %add17 = add nsw i32 %tmp_15, %tmp_16
  store i32 %add17, i32* %total_primes, align 4
  %tmp_18 = load i32, i32* %current_num, align 4
  %cmp19 = icmp sgt i32 %tmp_18, 10
  br i1 %cmp19, label %if.then20, label %if.else23

if.then20:                                        ; preds = %if.then14
  %tmp_21 = load i32, i32* %prime_counter, align 4
  %add22 = add nsw i32 %tmp_21, 1
  store i32 %add22, i32* %prime_counter, align 4
  br label %if.end24

if.else23:                                        ; preds = %if.then14
  br label %if.end24

if.end24:                                         ; preds = %if.else23, %if.then20
  br label %if.end27

if.else25:                                        ; preds = %while.end
  %tmp_26 = load i32, i32* %prime_counter, align 4
  %sub = sub nsw i32 %tmp_26, 1
  store i32 %sub, i32* %prime_counter, align 4
  br label %if.end27

if.end27:                                         ; preds = %if.else25, %if.end24
  %tmp_28 = load i32, i32* %current_num, align 4
  %add29 = add nsw i32 %tmp_28, 1
  store i32 %add29, i32* %current_num, align 4
  br label %while.cond

while.end30:                                      ; preds = %while.cond
  br label %while.cond31

while.cond31:                                     ; preds = %if.end46, %while.end30
  %tmp_32 = load i32, i32* %fib_count, align 4
  %cmp33 = icmp slt i32 %tmp_32, 15
  br i1 %cmp33, label %while.body34, label %while.end54

while.body34:                                     ; preds = %while.cond31
  %tmp_35 = load i32, i32* %fib_a, align 4
  %rem36 = srem i32 %tmp_35, 2
  %cmp37 = icmp eq i32 %rem36, 0
  br i1 %cmp37, label %if.then38, label %if.else42

if.then38:                                        ; preds = %while.body34
  %tmp_39 = load i32, i32* %even_fib_sum, align 4
  %tmp_40 = load i32, i32* %fib_a, align 4
  %add41 = add nsw i32 %tmp_39, %tmp_40
  store i32 %add41, i32* %even_fib_sum, align 4
  br label %if.end46

if.else42:                                        ; preds = %while.body34
  %tmp_43 = load i32, i32* %even_fib_sum, align 4
  %tmp_44 = load i32, i32* %fib_a, align 4
  %div = sdiv i32 %tmp_44, 2
  %sub45 = sub nsw i32 %tmp_43, %div
  store i32 %sub45, i32* %even_fib_sum, align 4
  br label %if.end46

if.end46:                                         ; preds = %if.else42, %if.then38
  %tmp_47 = load i32, i32* %fib_a, align 4
  %tmp_48 = load i32, i32* %fib_b, align 4
  %add49 = add nsw i32 %tmp_47, %tmp_48
  store i32 %add49, i32* %fib_temp, align 4
  %tmp_50 = load i32, i32* %fib_b, align 4
  store i32 %tmp_50, i32* %fib_a, align 4
  %tmp_51 = load i32, i32* %fib_temp, align 4
  store i32 %tmp_51, i32* %fib_b, align 4
  %tmp_52 = load i32, i32* %fib_count, align 4
  %add53 = add nsw i32 %tmp_52, 1
  store i32 %add53, i32* %fib_count, align 4
  br label %while.cond31

while.end54:                                      ; preds = %while.cond31
  br label %while.cond55

while.cond55:                                     ; preds = %if.end72, %while.end54
  %tmp_56 = load i32, i32* %fact_counter, align 4
  %tmp_57 = load i32, i32* %fact_num, align 4
  %cmp58 = icmp sle i32 %tmp_56, %tmp_57
  br i1 %cmp58, label %while.body59, label %while.end73

while.body59:                                     ; preds = %while.cond55
  %tmp_60 = load i32, i32* %factorial, align 4
  %tmp_61 = load i32, i32* %fact_counter, align 4
  %mul62 = mul nsw i32 %tmp_60, %tmp_61
  store i32 %mul62, i32* %factorial, align 4
  %tmp_63 = load i32, i32* %fact_counter, align 4
  %rem64 = srem i32 %tmp_63, 2
  %cmp65 = icmp eq i32 %rem64, 0
  br i1 %cmp65, label %if.then66, label %if.else69

if.then66:                                        ; preds = %while.body59
  %tmp_67 = load i32, i32* %fact_counter, align 4
  %add68 = add nsw i32 %tmp_67, 2
  store i32 %add68, i32* %fact_counter, align 4
  br label %if.end72

if.else69:                                        ; preds = %while.body59
  %tmp_70 = load i32, i32* %fact_counter, align 4
  %add71 = add nsw i32 %tmp_70, 1
  store i32 %add71, i32* %fact_counter, align 4
  br label %if.end72

if.end72:                                         ; preds = %if.else69, %if.then66
  br label %while.cond55

while.end73:                                      ; preds = %while.cond55
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %tmp_74 = load i32, i32* %total_primes, align 4
  %tmp_75 = load i32, i32* %even_fib_sum, align 4
  %cmp76 = icmp sgt i32 %tmp_74, %tmp_75
  br i1 %cmp76, label %if.then77, label %if.else81

if.then77:                                        ; preds = %while.end73
  %tmp_78 = load i32, i32* %factorial, align 4
  %tmp_79 = load i32, i32* %prime_counter, align 4
  %sub80 = sub nsw i32 %tmp_78, %tmp_79
  store i32 %sub80, i32* %final_result, align 4
  br label %if.end93

if.else81:                                        ; preds = %while.end73
  %tmp_82 = load i32, i32* %total_primes, align 4
  %tmp_83 = load i32, i32* %even_fib_sum, align 4
  %cmp84 = icmp slt i32 %tmp_82, %tmp_83
  br i1 %cmp84, label %if.then85, label %if.else89

if.then85:                                        ; preds = %if.else81
  %tmp_86 = load i32, i32* %factorial, align 4
  %tmp_87 = load i32, i32* %prime_counter, align 4
  %add88 = add nsw i32 %tmp_86, %tmp_87
  store i32 %add88, i32* %final_result, align 4
  br label %if.end92

if.else89:                                        ; preds = %if.else81
  %tmp_90 = load i32, i32* %prime_counter, align 4
  %mul91 = mul nsw i32 %tmp_90, 2
  store i32 %mul91, i32* %final_result, align 4
  br label %if.end92

if.end92:                                         ; preds = %if.else89, %if.then85
  br label %if.end93

if.end93:                                         ; preds = %if.end92, %if.then77
  br label %while.cond94

while.cond94:                                     ; preds = %if.end115, %if.end93
  %tmp_95 = load i32, i32* %final_result, align 4
  %cmp96 = icmp sgt i32 %tmp_95, 0
  br i1 %cmp96, label %while.body97, label %while.end116

while.body97:                                     ; preds = %while.cond94
  %tmp_98 = load i32, i32* %final_result, align 4
  %rem99 = srem i32 %tmp_98, 3
  %cmp100 = icmp eq i32 %rem99, 0
  br i1 %cmp100, label %if.then101, label %if.else104

if.then101:                                       ; preds = %while.body97
  %tmp_102 = load i32, i32* %final_result, align 4
  %div103 = sdiv i32 %tmp_102, 2
  store i32 %div103, i32* %final_result, align 4
  br label %if.end115

if.else104:                                       ; preds = %while.body97
  %tmp_105 = load i32, i32* %final_result, align 4
  %rem106 = srem i32 %tmp_105, 4
  %cmp107 = icmp eq i32 %rem106, 1
  br i1 %cmp107, label %if.then108, label %if.else111

if.then108:                                       ; preds = %if.else104
  %tmp_109 = load i32, i32* %final_result, align 4
  %sub110 = sub nsw i32 %tmp_109, 5
  store i32 %sub110, i32* %final_result, align 4
  br label %if.end114

if.else111:                                       ; preds = %if.else104
  %tmp_112 = load i32, i32* %final_result, align 4
  %sub113 = sub nsw i32 %tmp_112, 1
  store i32 %sub113, i32* %final_result, align 4
  br label %if.end114

if.end114:                                        ; preds = %if.else111, %if.then108
  br label %if.end115

if.end115:                                        ; preds = %if.end114, %if.then101
  br label %while.cond94

while.end116:                                     ; preds = %while.cond94
  %tmp_117 = load i32, i32* %final_result, align 4
  ret i32 %tmp_117
}
