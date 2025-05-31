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
  br label %while.cond

while.cond:                                       ; preds = %if.end27, %mainEntry
  %tmp_ = load i32, i32* %current_num, align 4
  %cmp = icmp slt i32 %tmp_, 50
  br i1 %cmp, label %while.body, label %while.end30

while.body:                                       ; preds = %while.cond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  %divisor = alloca i32, align 4
  store i32 2, i32* %divisor, align 4
  br label %while.cond2

while.cond2:                                      ; preds = %if.else, %while.body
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
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %tmp_55 = load i32, i32* %total_primes, align 4
  %tmp_56 = load i32, i32* %even_fib_sum, align 4
  %cmp57 = icmp sgt i32 %tmp_55, %tmp_56
  br i1 %cmp57, label %if.then58, label %if.else62

if.then58:                                        ; preds = %while.end54
  %tmp_60 = load i32, i32* %prime_counter, align 4
  %sub61 = sub nsw i32 1, %tmp_60
  store i32 %sub61, i32* %final_result, align 4
  br label %if.end74

if.else62:                                        ; preds = %while.end54
  %tmp_63 = load i32, i32* %total_primes, align 4
  %tmp_64 = load i32, i32* %even_fib_sum, align 4
  %cmp65 = icmp slt i32 %tmp_63, %tmp_64
  br i1 %cmp65, label %if.then66, label %if.else70

if.then66:                                        ; preds = %if.else62
  %tmp_68 = load i32, i32* %prime_counter, align 4
  %add69 = add nsw i32 1, %tmp_68
  store i32 %add69, i32* %final_result, align 4
  br label %if.end73

if.else70:                                        ; preds = %if.else62
  %tmp_71 = load i32, i32* %prime_counter, align 4
  %mul72 = mul nsw i32 %tmp_71, 2
  store i32 %mul72, i32* %final_result, align 4
  br label %if.end73

if.end73:                                         ; preds = %if.else70, %if.then66
  br label %if.end74

if.end74:                                         ; preds = %if.end73, %if.then58
  br label %while.cond75

while.cond75:                                     ; preds = %if.end96, %if.end74
  %tmp_76 = load i32, i32* %final_result, align 4
  %cmp77 = icmp sgt i32 %tmp_76, 0
  br i1 %cmp77, label %while.body78, label %while.end97

while.body78:                                     ; preds = %while.cond75
  %tmp_79 = load i32, i32* %final_result, align 4
  %rem80 = srem i32 %tmp_79, 3
  %cmp81 = icmp eq i32 %rem80, 0
  br i1 %cmp81, label %if.then82, label %if.else85

if.then82:                                        ; preds = %while.body78
  %tmp_83 = load i32, i32* %final_result, align 4
  %div84 = sdiv i32 %tmp_83, 2
  store i32 %div84, i32* %final_result, align 4
  br label %if.end96

if.else85:                                        ; preds = %while.body78
  %tmp_86 = load i32, i32* %final_result, align 4
  %rem87 = srem i32 %tmp_86, 4
  %cmp88 = icmp eq i32 %rem87, 1
  br i1 %cmp88, label %if.then89, label %if.else92

if.then89:                                        ; preds = %if.else85
  %tmp_90 = load i32, i32* %final_result, align 4
  %sub91 = sub nsw i32 %tmp_90, 5
  store i32 %sub91, i32* %final_result, align 4
  br label %if.end95

if.else92:                                        ; preds = %if.else85
  %tmp_93 = load i32, i32* %final_result, align 4
  %sub94 = sub nsw i32 %tmp_93, 1
  store i32 %sub94, i32* %final_result, align 4
  br label %if.end95

if.end95:                                         ; preds = %if.else92, %if.then89
  br label %if.end96

if.end96:                                         ; preds = %if.end95, %if.then82
  br label %while.cond75

while.end97:                                      ; preds = %while.cond75
  %tmp_98 = load i32, i32* %final_result, align 4
  ret i32 %tmp_98
}
