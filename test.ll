; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %FLAG_A = alloca i32, align 4
  store i32 0, i32* %FLAG_A, align 4
  %FLAG_B = alloca i32, align 4
  store i32 5, i32* %FLAG_B, align 4
  %FLAG_C = alloca i32, align 4
  store i32 10, i32* %FLAG_C, align 4
  %LOOP_COUNT = alloca i32, align 4
  store i32 3, i32* %LOOP_COUNT, align 4
  %result = alloca i32, align 4
  %tmp_ = load i32, i32* %FLAG_B, align 4
  store i32 %tmp_, i32* %result, align 4
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %temp = alloca i32, align 4
  store i32 0, i32* %temp, align 4
  %tmp_1 = load i32, i32* %FLAG_A, align 4
  %tobool = icmp ne i32 %tmp_1, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  %tmp_2 = load i32, i32* %FLAG_C, align 4
  %mul = mul nsw i32 %tmp_2, 2
  store i32 %mul, i32* %temp, align 4
  %tmp_3 = load i32, i32* %result, align 4
  %tmp_4 = load i32, i32* %temp, align 4
  %add = add nsw i32 %tmp_3, %tmp_4
  store i32 %add, i32* %result, align 4
  br label %if.end13

if.else:                                          ; preds = %mainEntry
  %tmp_5 = load i32, i32* %FLAG_B, align 4
  %tmp_6 = load i32, i32* %LOOP_COUNT, align 4
  %cmp = icmp sgt i32 %tmp_5, %tmp_6
  br i1 %cmp, label %if.then7, label %if.else12

if.then7:                                         ; preds = %if.else
  %tmp_8 = load i32, i32* %result, align 4
  %tmp_9 = load i32, i32* %FLAG_B, align 4
  %add10 = add nsw i32 %tmp_8, %tmp_9
  store i32 %add10, i32* %result, align 4
  %tmp_11 = load i32, i32* %FLAG_C, align 4
  %div = sdiv i32 %tmp_11, 2
  store i32 %div, i32* %temp, align 4
  br label %if.end

if.else12:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else12, %if.then7
  br label %if.end13

if.end13:                                         ; preds = %if.end, %if.then
  br label %while.cond

while.cond:                                       ; preds = %if.end30, %if.end13
  %tmp_14 = load i32, i32* %counter, align 4
  %tmp_15 = load i32, i32* %LOOP_COUNT, align 4
  %cmp16 = icmp slt i32 %tmp_14, %tmp_15
  br i1 %cmp16, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_17 = load i32, i32* %FLAG_C, align 4
  %tobool18 = icmp ne i32 %tmp_17, 0
  br i1 %tobool18, label %if.then19, label %if.else23

if.then19:                                        ; preds = %while.body
  %tmp_20 = load i32, i32* %temp, align 4
  %tmp_21 = load i32, i32* %FLAG_C, align 4
  %add22 = add nsw i32 %tmp_20, %tmp_21
  store i32 %add22, i32* %temp, align 4
  br label %if.end25

if.else23:                                        ; preds = %while.body
  %tmp_24 = load i32, i32* %counter, align 4
  store i32 %tmp_24, i32* %temp, align 4
  br label %if.end25

if.end25:                                         ; preds = %if.else23, %if.then19
  br i1 false, label %if.then26, label %if.else29

if.then26:                                        ; preds = %if.end25
  %tmp_27 = load i32, i32* %result, align 4
  %add28 = add nsw i32 %tmp_27, 2
  store i32 %add28, i32* %result, align 4
  br label %if.end30

if.else29:                                        ; preds = %if.end25
  br label %if.end30

if.end30:                                         ; preds = %if.else29, %if.then26
  %tmp_31 = load i32, i32* %counter, align 4
  %add32 = add nsw i32 %tmp_31, 1
  store i32 %add32, i32* %counter, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %unused_var = alloca i32, align 4
  %tmp_33 = load i32, i32* %FLAG_A, align 4
  %tmp_34 = load i32, i32* %FLAG_C, align 4
  %add35 = add nsw i32 %tmp_33, %tmp_34
  store i32 %add35, i32* %unused_var, align 4
  %tmp_36 = load i32, i32* %result, align 4
  %tmp_37 = load i32, i32* %temp, align 4
  %add38 = add nsw i32 %tmp_36, %tmp_37
  %tmp_39 = load i32, i32* %LOOP_COUNT, align 4
  %add40 = add nsw i32 %add38, %tmp_39
  ret i32 %add40
}
