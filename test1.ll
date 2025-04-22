; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end4, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_, 6
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %j = alloca i32, align 4
  %tmp_1 = load i32, i32* %i, align 4
  store i32 %tmp_1, i32* %j, align 4
  br label %while.cond2

while.end:                                        ; preds = %while.cond
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %tmp_24 = load i32, i32* %a, align 4
  %cmp25 = icmp ne i32 %tmp_24, 0
  br i1 %cmp25, label %land.lhs.true, label %if.else22

while.cond2:                                      ; preds = %if.end11, %if.then9, %while.body
  %tmp_5 = load i32, i32* %j, align 4
  %cmp6 = icmp slt i32 %tmp_5, 6
  br i1 %cmp6, label %while.body3, label %while.end4

while.body3:                                      ; preds = %while.cond2
  %tmp_7 = load i32, i32* %j, align 4
  %cmp8 = icmp eq i32 %tmp_7, 5
  br i1 %cmp8, label %if.then, label %if.else

while.end4:                                       ; preds = %if.then, %while.cond2
  %tmp_19 = load i32, i32* %i, align 4
  %add20 = add i32 %tmp_19, 1
  store i32 %add20, i32* %i, align 4
  br label %while.cond

if.then:                                          ; preds = %while.body3
  br label %while.end4
  br label %if.end

if.else:                                          ; preds = %while.body3
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_12 = load i32, i32* %j, align 4
  %rem = srem i32 %tmp_12, 2
  %cmp13 = icmp eq i32 %rem, 0
  br i1 %cmp13, label %if.then9, label %if.else10

if.then9:                                         ; preds = %if.end
  %tmp_14 = load i32, i32* %j, align 4
  %add = add i32 %tmp_14, 1
  store i32 %add, i32* %j, align 4
  br label %while.cond2
  br label %if.end11

if.else10:                                        ; preds = %if.end
  br label %if.end11

if.end11:                                         ; preds = %if.else10, %if.then9
  %tmp_15 = load i32, i32* %result, align 4
  %add16 = add i32 %tmp_15, 1
  store i32 %add16, i32* %result, align 4
  %tmp_17 = load i32, i32* %j, align 4
  %add18 = add i32 %tmp_17, 1
  store i32 %add18, i32* %j, align 4
  br label %while.cond2

if.then21:                                        ; preds = %land.lhs.true
  ret i32 -65535
  br label %if.end23

if.else22:                                        ; preds = %land.lhs.true, %while.end
  br label %if.end23

if.end23:                                         ; preds = %if.else22, %if.then21
  %tmp_28 = load i32, i32* %result, align 4
  ret i32 %tmp_28

land.lhs.true:                                    ; preds = %while.end
  %tmp_26 = load i32, i32* %b, align 4
  %cmp27 = icmp ne i32 %tmp_26, 0
  br i1 %cmp27, label %if.then21, label %if.else22
}
