; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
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
  br label %while.cond

while.cond:                                       ; preds = %if.end, %mainEntry
  %tmp_ = load i32, i32* %fib_count, align 4
  %cmp = icmp slt i32 %tmp_, 15
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %fib_a, align 4
  %rem = srem i32 %tmp_1, 2
  %cmp2 = icmp eq i32 %rem, 0
  br i1 %cmp2, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  %tmp_3 = load i32, i32* %even_fib_sum, align 4
  %tmp_4 = load i32, i32* %fib_a, align 4
  %add = add nsw i32 %tmp_3, %tmp_4
  store i32 %add, i32* %even_fib_sum, align 4
  br label %if.end

if.else:                                          ; preds = %while.body
  %tmp_5 = load i32, i32* %even_fib_sum, align 4
  %tmp_6 = load i32, i32* %fib_a, align 4
  %div = sdiv i32 %tmp_6, 2
  %sub = sub nsw i32 %tmp_5, %div
  store i32 %sub, i32* %even_fib_sum, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_7 = load i32, i32* %fib_a, align 4
  %tmp_8 = load i32, i32* %fib_b, align 4
  %add9 = add nsw i32 %tmp_7, %tmp_8
  store i32 %add9, i32* %fib_temp, align 4
  %tmp_10 = load i32, i32* %fib_b, align 4
  store i32 %tmp_10, i32* %fib_a, align 4
  %tmp_11 = load i32, i32* %fib_temp, align 4
  store i32 %tmp_11, i32* %fib_b, align 4
  %tmp_12 = load i32, i32* %fib_count, align 4
  %add13 = add nsw i32 %tmp_12, 1
  store i32 %add13, i32* %fib_count, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  br label %while.cond14

while.cond14:                                     ; preds = %if.end30, %while.end
  %tmp_15 = load i32, i32* %fact_counter, align 4
  %cmp17 = icmp sle i32 %tmp_15, 5
  br i1 %cmp17, label %while.body18, label %while.end31

while.body18:                                     ; preds = %while.cond14
  %tmp_19 = load i32, i32* %factorial, align 4
  %tmp_20 = load i32, i32* %fact_counter, align 4
  %mul = mul nsw i32 %tmp_19, %tmp_20
  store i32 %mul, i32* %factorial, align 4
  %tmp_21 = load i32, i32* %fact_counter, align 4
  %rem22 = srem i32 %tmp_21, 2
  %cmp23 = icmp eq i32 %rem22, 0
  br i1 %cmp23, label %if.then24, label %if.else27

if.then24:                                        ; preds = %while.body18
  %tmp_25 = load i32, i32* %fact_counter, align 4
  %add26 = add nsw i32 %tmp_25, 2
  store i32 %add26, i32* %fact_counter, align 4
  br label %if.end30

if.else27:                                        ; preds = %while.body18
  %tmp_28 = load i32, i32* %fact_counter, align 4
  %add29 = add nsw i32 %tmp_28, 1
  store i32 %add29, i32* %fact_counter, align 4
  br label %if.end30

if.end30:                                         ; preds = %if.else27, %if.then24
  br label %while.cond14

while.end31:                                      ; preds = %while.cond14
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %tmp_33 = load i32, i32* %even_fib_sum, align 4
  %cmp34 = icmp sgt i32 0, %tmp_33
  br i1 %cmp34, label %if.then35, label %if.else39

if.then35:                                        ; preds = %while.end31
  %tmp_36 = load i32, i32* %factorial, align 4
  %sub38 = sub nsw i32 %tmp_36, 0
  store i32 %sub38, i32* %final_result, align 4
  br label %if.end51

if.else39:                                        ; preds = %while.end31
  %tmp_41 = load i32, i32* %even_fib_sum, align 4
  %cmp42 = icmp slt i32 0, %tmp_41
  br i1 %cmp42, label %if.then43, label %if.else47

if.then43:                                        ; preds = %if.else39
  %tmp_44 = load i32, i32* %factorial, align 4
  %add46 = add nsw i32 %tmp_44, 0
  store i32 %add46, i32* %final_result, align 4
  br label %if.end50

if.else47:                                        ; preds = %if.else39
  store i32 0, i32* %final_result, align 4
  br label %if.end50

if.end50:                                         ; preds = %if.else47, %if.then43
  br label %if.end51

if.end51:                                         ; preds = %if.end50, %if.then35
  br label %while.cond52

while.cond52:                                     ; preds = %if.end73, %if.end51
  %tmp_53 = load i32, i32* %final_result, align 4
  %cmp54 = icmp sgt i32 %tmp_53, 0
  br i1 %cmp54, label %while.body55, label %while.end74

while.body55:                                     ; preds = %while.cond52
  %tmp_56 = load i32, i32* %final_result, align 4
  %rem57 = srem i32 %tmp_56, 3
  %cmp58 = icmp eq i32 %rem57, 0
  br i1 %cmp58, label %if.then59, label %if.else62

if.then59:                                        ; preds = %while.body55
  %tmp_60 = load i32, i32* %final_result, align 4
  %div61 = sdiv i32 %tmp_60, 2
  store i32 %div61, i32* %final_result, align 4
  br label %if.end73

if.else62:                                        ; preds = %while.body55
  %tmp_63 = load i32, i32* %final_result, align 4
  %rem64 = srem i32 %tmp_63, 4
  %cmp65 = icmp eq i32 %rem64, 1
  br i1 %cmp65, label %if.then66, label %if.else69

if.then66:                                        ; preds = %if.else62
  %tmp_67 = load i32, i32* %final_result, align 4
  %sub68 = sub nsw i32 %tmp_67, 5
  store i32 %sub68, i32* %final_result, align 4
  br label %if.end72

if.else69:                                        ; preds = %if.else62
  %tmp_70 = load i32, i32* %final_result, align 4
  %sub71 = sub nsw i32 %tmp_70, 1
  store i32 %sub71, i32* %final_result, align 4
  br label %if.end72

if.end72:                                         ; preds = %if.else69, %if.then66
  br label %if.end73

if.end73:                                         ; preds = %if.end72, %if.then59
  br label %while.cond52

while.end74:                                      ; preds = %while.cond52
  %tmp_75 = load i32, i32* %final_result, align 4
  ret i32 %tmp_75
}
