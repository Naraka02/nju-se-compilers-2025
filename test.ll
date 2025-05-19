; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 20, i32* %x, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  %threshold = alloca i32, align 4
  %tmp_ = load i32, i32* %x, align 4
  %rem = srem i32 %tmp_, 10
  store i32 %rem, i32* %threshold, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end28, %if.then25, %mainEntry
  %tmp_1 = load i32, i32* %count, align 4
  %cmp = icmp slt i32 %tmp_1, 20
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %delta = alloca i32, align 4
  %tmp_2 = load i32, i32* %x, align 4
  %tmp_3 = load i32, i32* %count, align 4
  %add = add nsw i32 %tmp_2, %tmp_3
  %rem4 = srem i32 %add, 5
  store i32 %rem4, i32* %delta, align 4
  %tmp_5 = load i32, i32* %delta, align 4
  %cmp6 = icmp eq i32 %tmp_5, 0
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  %tmp_7 = load i32, i32* %threshold, align 4
  %add8 = add nsw i32 2, %tmp_7
  store i32 %add8, i32* %threshold, align 4
  br label %if.end18

if.else:                                          ; preds = %while.body
  %tmp_9 = load i32, i32* %delta, align 4
  %cmp10 = icmp eq i32 %tmp_9, 1
  br i1 %cmp10, label %if.then11, label %if.else16

if.then11:                                        ; preds = %if.else
  %tmp_12 = load i32, i32* %threshold, align 4
  %cmp13 = icmp sgt i32 %tmp_12, 15
  br i1 %cmp13, label %if.then14, label %if.else15

if.then14:                                        ; preds = %if.then11
  ret i32 -1

if.else15:                                        ; preds = %if.then11
  br label %if.end

if.end:                                           ; preds = %if.else15
  br label %if.end17

if.else16:                                        ; preds = %if.else
  br label %if.end17

if.end17:                                         ; preds = %if.else16, %if.end
  br label %if.end18

if.end18:                                         ; preds = %if.end17, %if.then
  %tmp_19 = load i32, i32* %delta, align 4
  %tmp_20 = load i32, i32* %count, align 4
  %add21 = add nsw i32 %tmp_19, %tmp_20
  store i32 %add21, i32* %count, align 4
  %tmp_22 = load i32, i32* %count, align 4
  %rem23 = srem i32 %tmp_22, 3
  %cmp24 = icmp eq i32 %rem23, 0
  br i1 %cmp24, label %if.then25, label %if.else27

if.then25:                                        ; preds = %if.end18
  %tmp_26 = load i32, i32* %delta, align 4
  %mul = mul nsw i32 %tmp_26, 2
  store i32 %mul, i32* %delta, align 4
  br label %while.cond

if.else27:                                        ; preds = %if.end18
  br label %if.end28

if.end28:                                         ; preds = %if.else27
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_29 = load i32, i32* %threshold, align 4
  ret i32 %tmp_29
}
