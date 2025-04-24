; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %kMax = alloca i32, align 4
  store i32 6, i32* %kMax, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %tmp_1 = load i32, i32* %kMax, align 4
  %cmp = icmp slt i32 %tmp_, %tmp_1
  br i1 %cmp, label %while.body, label %while.end23

while.body:                                       ; preds = %while.cond
  %j = alloca i32, align 4
  %tmp_2 = load i32, i32* %i, align 4
  store i32 %tmp_2, i32* %j, align 4
  br label %while.cond3

while.cond3:                                      ; preds = %if.end16, %if.then13, %while.body
  %tmp_4 = load i32, i32* %j, align 4
  %tmp_5 = load i32, i32* %kMax, align 4
  %cmp6 = icmp slt i32 %tmp_4, %tmp_5
  br i1 %cmp6, label %while.body7, label %while.end

while.body7:                                      ; preds = %while.cond3
  %tmp_8 = load i32, i32* %j, align 4
  %tmp_9 = load i32, i32* %kMax, align 4
  %sub = sub i32 %tmp_9, 1
  %cmp10 = icmp eq i32 %tmp_8, %sub
  br i1 %cmp10, label %if.then, label %if.else

if.then:                                          ; preds = %while.body7
  br label %while.end

if.else:                                          ; preds = %while.body7
  br label %if.end

if.end:                                           ; preds = %if.else
  %tmp_11 = load i32, i32* %j, align 4
  %rem = srem i32 %tmp_11, 2
  %cmp12 = icmp eq i32 %rem, 0
  br i1 %cmp12, label %if.then13, label %if.else15

if.then13:                                        ; preds = %if.end
  %tmp_14 = load i32, i32* %j, align 4
  %add = add i32 %tmp_14, 1
  store i32 %add, i32* %j, align 4
  br label %while.cond3

if.else15:                                        ; preds = %if.end
  br label %if.end16

if.end16:                                         ; preds = %if.else15
  %tmp_17 = load i32, i32* %result, align 4
  %add18 = add i32 %tmp_17, 1
  store i32 %add18, i32* %result, align 4
  %tmp_19 = load i32, i32* %j, align 4
  %add20 = add i32 %tmp_19, 1
  store i32 %add20, i32* %j, align 4
  br label %while.cond3

while.end:                                        ; preds = %if.then, %while.cond3
  %tmp_21 = load i32, i32* %i, align 4
  %add22 = add i32 %tmp_21, 1
  store i32 %add22, i32* %i, align 4
  br label %while.cond

while.end23:                                      ; preds = %while.cond
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %tmp_24 = load i32, i32* %a, align 4
  %cmp25 = icmp ne i32 %tmp_24, 0
  br i1 %cmp25, label %land.lhs.true, label %if.else29

land.lhs.true:                                    ; preds = %while.end23
  %tmp_26 = load i32, i32* %b, align 4
  %cmp27 = icmp ne i32 %tmp_26, 0
  br i1 %cmp27, label %if.then28, label %if.else29

if.then28:                                        ; preds = %land.lhs.true
  ret i32 -65535

if.else29:                                        ; preds = %land.lhs.true, %while.end23
  br label %if.end30

if.end30:                                         ; preds = %if.else29
  %tmp_31 = load i32, i32* %result, align 4
  ret i32 %tmp_31
}
