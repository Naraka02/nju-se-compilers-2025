; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 5, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 10, i32* %b, align 4
  %x = alloca i32, align 4
  store i32 0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 1, i32* %y, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp sgt i32 %tmp_, 10
  br i1 %cmp, label %if.then, label %if.else22

if.then:                                          ; preds = %mainEntry
  %current_b = alloca i32, align 4
  %tmp_1 = load i32, i32* %b, align 4
  store i32 %tmp_1, i32* %current_b, align 4
  %current_x = alloca i32, align 4
  %tmp_2 = load i32, i32* %x, align 4
  store i32 %tmp_2, i32* %current_x, align 4
  %current_y = alloca i32, align 4
  %tmp_3 = load i32, i32* %y, align 4
  store i32 %tmp_3, i32* %current_y, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end19, %if.then
  %tmp_4 = load i32, i32* %current_b, align 4
  %cmp5 = icmp slt i32 %tmp_4, 100
  br i1 %cmp5, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_6 = load i32, i32* %a, align 4
  %tmp_7 = load i32, i32* %current_x, align 4
  %add = add nsw i32 %tmp_6, %tmp_7
  store i32 %add, i32* %current_x, align 4
  %tmp_8 = load i32, i32* %current_x, align 4
  %rem = srem i32 %tmp_8, 2
  %cmp9 = icmp eq i32 %rem, 0
  br i1 %cmp9, label %if.then10, label %if.else

if.then10:                                        ; preds = %while.body
  %tmp_11 = load i32, i32* %current_y, align 4
  %mul = mul nsw i32 2, %tmp_11
  store i32 %mul, i32* %current_y, align 4
  br label %if.end19

if.else:                                          ; preds = %while.body
  %tmp_12 = load i32, i32* %current_x, align 4
  %tmp_13 = load i32, i32* %current_b, align 4
  %add14 = add nsw i32 %tmp_12, %tmp_13
  store i32 %add14, i32* %current_b, align 4
  %tmp_15 = load i32, i32* %current_y, align 4
  %cmp16 = icmp sgt i32 %tmp_15, 50
  br i1 %cmp16, label %if.then17, label %if.else18

if.then17:                                        ; preds = %if.else
  br label %while.end

if.else18:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else18
  br label %if.end19

if.end19:                                         ; preds = %if.end, %if.then10
  br label %while.cond

while.end:                                        ; preds = %if.then17, %while.cond
  %tmp_20 = load i32, i32* %current_x, align 4
  store i32 %tmp_20, i32* %x, align 4
  %tmp_21 = load i32, i32* %current_y, align 4
  store i32 %tmp_21, i32* %y, align 4
  br label %if.end51

if.else22:                                        ; preds = %mainEntry
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond23

while.cond23:                                     ; preds = %if.end47, %if.else22
  %tmp_24 = load i32, i32* %i, align 4
  %cmp25 = icmp slt i32 %tmp_24, 5
  br i1 %cmp25, label %while.body26, label %while.end50

while.body26:                                     ; preds = %while.cond23
  %tmp_27 = load i32, i32* %x, align 4
  %tmp_28 = load i32, i32* %b, align 4
  %sub = sub nsw i32 %tmp_27, %tmp_28
  store i32 %sub, i32* %x, align 4
  %tmp_29 = load i32, i32* %x, align 4
  %cmp30 = icmp eq i32 %tmp_29, -1
  br i1 %cmp30, label %if.then31, label %if.else34

if.then31:                                        ; preds = %while.body26
  %tmp_32 = load i32, i32* %y, align 4
  %add33 = add nsw i32 3, %tmp_32
  store i32 %add33, i32* %y, align 4
  br label %if.end42

if.else34:                                        ; preds = %while.body26
  %tmp_35 = load i32, i32* %x, align 4
  %cmp36 = icmp eq i32 %tmp_35, -2
  br i1 %cmp36, label %if.then37, label %if.else40

if.then37:                                        ; preds = %if.else34
  %tmp_38 = load i32, i32* %y, align 4
  %sub39 = sub nsw i32 %tmp_38, 1
  store i32 %sub39, i32* %y, align 4
  br label %if.end41

if.else40:                                        ; preds = %if.else34
  store i32 0, i32* %y, align 4
  br label %if.end41

if.end41:                                         ; preds = %if.else40, %if.then37
  br label %if.end42

if.end42:                                         ; preds = %if.end41, %if.then31
  %tmp_43 = load i32, i32* %y, align 4
  %cmp44 = icmp eq i32 %tmp_43, 0
  br i1 %cmp44, label %if.then45, label %if.else46

if.then45:                                        ; preds = %if.end42
  store i32 5, i32* %i, align 4
  br label %if.end47

if.else46:                                        ; preds = %if.end42
  br label %if.end47

if.end47:                                         ; preds = %if.else46, %if.then45
  %tmp_48 = load i32, i32* %i, align 4
  %add49 = add nsw i32 %tmp_48, 1
  store i32 %add49, i32* %i, align 4
  br label %while.cond23

while.end50:                                      ; preds = %while.cond23
  br label %if.end51

if.end51:                                         ; preds = %while.end50, %while.end
  %tmp_52 = load i32, i32* %x, align 4
  %tmp_53 = load i32, i32* %y, align 4
  %add54 = add nsw i32 %tmp_52, %tmp_53
  ret i32 %add54
}
