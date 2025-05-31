; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end12, %mainEntry
  %tmp_ = load i32, i32* %final_result, align 4
  %cmp = icmp sgt i32 %tmp_, 0
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %final_result, align 4
  %rem = srem i32 %tmp_1, 3
  %cmp2 = icmp eq i32 %rem, 0
  br i1 %cmp2, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  %tmp_3 = load i32, i32* %final_result, align 4
  %div = sdiv i32 %tmp_3, 2
  store i32 %div, i32* %final_result, align 4
  br label %if.end12

if.else:                                          ; preds = %while.body
  %tmp_4 = load i32, i32* %final_result, align 4
  %rem5 = srem i32 %tmp_4, 4
  %cmp6 = icmp eq i32 %rem5, 1
  br i1 %cmp6, label %if.then7, label %if.else9

if.then7:                                         ; preds = %if.else
  %tmp_8 = load i32, i32* %final_result, align 4
  %sub = sub nsw i32 %tmp_8, 5
  store i32 %sub, i32* %final_result, align 4
  br label %if.end

if.else9:                                         ; preds = %if.else
  %tmp_10 = load i32, i32* %final_result, align 4
  %sub11 = sub nsw i32 %tmp_10, 1
  store i32 %sub11, i32* %final_result, align 4
  br label %if.end

if.end:                                           ; preds = %if.else9, %if.then7
  br label %if.end12

if.end12:                                         ; preds = %if.end, %if.then
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_13 = load i32, i32* %final_result, align 4
  ret i32 %tmp_13
}
