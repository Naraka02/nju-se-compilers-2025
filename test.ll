; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  store i32 0, i32* %final_result, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end30, %mainEntry
  %tmp_13 = load i32, i32* %final_result, align 4
  %cmp14 = icmp sgt i32 %tmp_13, 0
  br i1 %cmp14, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_15 = load i32, i32* %final_result, align 4
  %rem = srem i32 %tmp_15, 3
  %cmp16 = icmp eq i32 %rem, 0
  br i1 %cmp16, label %if.then17, label %if.else19

if.then17:                                        ; preds = %while.body
  %tmp_18 = load i32, i32* %final_result, align 4
  %div = sdiv i32 %tmp_18, 2
  store i32 %div, i32* %final_result, align 4
  br label %if.end30

if.else19:                                        ; preds = %while.body
  %tmp_20 = load i32, i32* %final_result, align 4
  %rem21 = srem i32 %tmp_20, 4
  %cmp22 = icmp eq i32 %rem21, 1
  br i1 %cmp22, label %if.then23, label %if.else26

if.then23:                                        ; preds = %if.else19
  %tmp_24 = load i32, i32* %final_result, align 4
  %sub25 = sub nsw i32 %tmp_24, 5
  store i32 %sub25, i32* %final_result, align 4
  br label %if.end29

if.else26:                                        ; preds = %if.else19
  %tmp_27 = load i32, i32* %final_result, align 4
  %sub28 = sub nsw i32 %tmp_27, 1
  store i32 %sub28, i32* %final_result, align 4
  br label %if.end29

if.end29:                                         ; preds = %if.else26, %if.then23
  br label %if.end30

if.end30:                                         ; preds = %if.end29, %if.then17
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_31 = load i32, i32* %final_result, align 4
  ret i32 %tmp_31
}
