; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  store i32 0, i32* %final_result, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end18, %mainEntry
  %tmp_ = load i32, i32* %final_result, align 4
  %cmp = icmp sgt i32 %tmp_, 0
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_4 = load i32, i32* %final_result, align 4
  %rem = srem i32 %tmp_4, 3
  %cmp5 = icmp eq i32 %rem, 0
  br i1 %cmp5, label %if.then6, label %if.else8

if.then6:                                         ; preds = %while.body
  %tmp_7 = load i32, i32* %final_result, align 4
  %div = sdiv i32 %tmp_7, 2
  store i32 %div, i32* %final_result, align 4
  br label %if.end18

if.else8:                                         ; preds = %while.body
  %tmp_9 = load i32, i32* %final_result, align 4
  %rem10 = srem i32 %tmp_9, 4
  %cmp11 = icmp eq i32 %rem10, 1
  br i1 %cmp11, label %if.then12, label %if.else14

if.then12:                                        ; preds = %if.else8
  %tmp_13 = load i32, i32* %final_result, align 4
  %sub = sub nsw i32 %tmp_13, 5
  store i32 %sub, i32* %final_result, align 4
  br label %if.end17

if.else14:                                        ; preds = %if.else8
  %tmp_15 = load i32, i32* %final_result, align 4
  %sub16 = sub nsw i32 %tmp_15, 1
  store i32 %sub16, i32* %final_result, align 4
  br label %if.end17

if.end17:                                         ; preds = %if.else14, %if.then12
  br label %if.end18

if.end18:                                         ; preds = %if.end17, %if.then6
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_19 = load i32, i32* %final_result, align 4
  ret i32 %tmp_19
}
