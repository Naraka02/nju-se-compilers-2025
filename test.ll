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
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end17, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %x, align 4
  %tmp_2 = load i32, i32* %b, align 4
  %sub = sub nsw i32 %tmp_1, %tmp_2
  store i32 %sub, i32* %x, align 4
  %tmp_3 = load i32, i32* %x, align 4
  %cmp4 = icmp eq i32 %tmp_3, -1
  br i1 %cmp4, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  %tmp_5 = load i32, i32* %y, align 4
  %add = add nsw i32 3, %tmp_5
  store i32 %add, i32* %y, align 4
  br label %if.end12

if.else:                                          ; preds = %while.body
  %tmp_6 = load i32, i32* %x, align 4
  %cmp7 = icmp eq i32 %tmp_6, -2
  br i1 %cmp7, label %if.then8, label %if.else11

if.then8:                                         ; preds = %if.else
  %tmp_9 = load i32, i32* %y, align 4
  %sub10 = sub nsw i32 %tmp_9, 1
  store i32 %sub10, i32* %y, align 4
  br label %if.end

if.else11:                                        ; preds = %if.else
  store i32 0, i32* %y, align 4
  br label %if.end

if.end:                                           ; preds = %if.else11, %if.then8
  br label %if.end12

if.end12:                                         ; preds = %if.end, %if.then
  %tmp_13 = load i32, i32* %y, align 4
  %cmp14 = icmp eq i32 %tmp_13, 0
  br i1 %cmp14, label %if.then15, label %if.else16

if.then15:                                        ; preds = %if.end12
  store i32 5, i32* %i, align 4
  br label %if.end17

if.else16:                                        ; preds = %if.end12
  br label %if.end17

if.end17:                                         ; preds = %if.else16, %if.then15
  %tmp_18 = load i32, i32* %i, align 4
  %add19 = add nsw i32 %tmp_18, 1
  store i32 %add19, i32* %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_20 = load i32, i32* %x, align 4
  %tmp_21 = load i32, i32* %y, align 4
  %add22 = add nsw i32 %tmp_20, %tmp_21
  ret i32 %add22
}
