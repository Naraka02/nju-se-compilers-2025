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
  %factorial = alloca i32, align 4
  store i32 1, i32* %factorial, align 4
  %fact_counter = alloca i32, align 4
  store i32 1, i32* %fact_counter, align 4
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

while.cond31:                                     ; preds = %if.end48, %while.end30
  %tmp_32 = load i32, i32* %fact_counter, align 4
  %cmp34 = icmp sle i32 %tmp_32, 5
  br i1 %cmp34, label %while.body35, label %while.end49

while.body35:                                     ; preds = %while.cond31
  %tmp_36 = load i32, i32* %factorial, align 4
  %tmp_37 = load i32, i32* %fact_counter, align 4
  %mul38 = mul nsw i32 %tmp_36, %tmp_37
  store i32 %mul38, i32* %factorial, align 4
  %tmp_39 = load i32, i32* %fact_counter, align 4
  %rem40 = srem i32 %tmp_39, 2
  %cmp41 = icmp eq i32 %rem40, 0
  br i1 %cmp41, label %if.then42, label %if.else45

if.then42:                                        ; preds = %while.body35
  %tmp_43 = load i32, i32* %fact_counter, align 4
  %add44 = add nsw i32 %tmp_43, 2
  store i32 %add44, i32* %fact_counter, align 4
  br label %if.end48

if.else45:                                        ; preds = %while.body35
  %tmp_46 = load i32, i32* %fact_counter, align 4
  %add47 = add nsw i32 %tmp_46, 1
  store i32 %add47, i32* %fact_counter, align 4
  br label %if.end48

if.end48:                                         ; preds = %if.else45, %if.then42
  br label %while.cond31

while.end49:                                      ; preds = %while.cond31
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %tmp_50 = load i32, i32* %total_primes, align 4
  %cmp52 = icmp sgt i32 %tmp_50, 0
  br i1 %cmp52, label %if.then53, label %if.else57

if.then53:                                        ; preds = %while.end49
  %tmp_54 = load i32, i32* %factorial, align 4
  %tmp_55 = load i32, i32* %prime_counter, align 4
  %sub56 = sub nsw i32 %tmp_54, %tmp_55
  store i32 %sub56, i32* %final_result, align 4
  br label %if.end69

if.else57:                                        ; preds = %while.end49
  %tmp_58 = load i32, i32* %total_primes, align 4
  %cmp60 = icmp slt i32 %tmp_58, 0
  br i1 %cmp60, label %if.then61, label %if.else65

if.then61:                                        ; preds = %if.else57
  %tmp_62 = load i32, i32* %factorial, align 4
  %tmp_63 = load i32, i32* %prime_counter, align 4
  %add64 = add nsw i32 %tmp_62, %tmp_63
  store i32 %add64, i32* %final_result, align 4
  br label %if.end68

if.else65:                                        ; preds = %if.else57
  %tmp_66 = load i32, i32* %prime_counter, align 4
  %mul67 = mul nsw i32 %tmp_66, 2
  store i32 %mul67, i32* %final_result, align 4
  br label %if.end68

if.end68:                                         ; preds = %if.else65, %if.then61
  br label %if.end69

if.end69:                                         ; preds = %if.end68, %if.then53
  br label %while.cond70

while.cond70:                                     ; preds = %if.end90, %if.end69
  %tmp_71 = load i32, i32* %final_result, align 4
  %cmp72 = icmp sgt i32 %tmp_71, 0
  br i1 %cmp72, label %while.body73, label %while.end91

while.body73:                                     ; preds = %while.cond70
  %tmp_74 = load i32, i32* %final_result, align 4
  %rem75 = srem i32 %tmp_74, 3
  %cmp76 = icmp eq i32 %rem75, 0
  br i1 %cmp76, label %if.then77, label %if.else79

if.then77:                                        ; preds = %while.body73
  %tmp_78 = load i32, i32* %final_result, align 4
  %div = sdiv i32 %tmp_78, 2
  store i32 %div, i32* %final_result, align 4
  br label %if.end90

if.else79:                                        ; preds = %while.body73
  %tmp_80 = load i32, i32* %final_result, align 4
  %rem81 = srem i32 %tmp_80, 4
  %cmp82 = icmp eq i32 %rem81, 1
  br i1 %cmp82, label %if.then83, label %if.else86

if.then83:                                        ; preds = %if.else79
  %tmp_84 = load i32, i32* %final_result, align 4
  %sub85 = sub nsw i32 %tmp_84, 5
  store i32 %sub85, i32* %final_result, align 4
  br label %if.end89

if.else86:                                        ; preds = %if.else79
  %tmp_87 = load i32, i32* %final_result, align 4
  %sub88 = sub nsw i32 %tmp_87, 1
  store i32 %sub88, i32* %final_result, align 4
  br label %if.end89

if.end89:                                         ; preds = %if.else86, %if.then83
  br label %if.end90

if.end90:                                         ; preds = %if.end89, %if.then77
  br label %while.cond70

while.end91:                                      ; preds = %while.cond70
  %tmp_92 = load i32, i32* %final_result, align 4
  ret i32 %tmp_92
}
