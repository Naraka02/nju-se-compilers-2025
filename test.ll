; ModuleID = 'module'
source_filename = "module"

@x = global i32 56
@y = global i32 98

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  %tmp_ = load i32, i32* @x, align 4
  store i32 %tmp_, i32* %a, align 4
  %b = alloca i32, align 4
  %tmp_1 = load i32, i32* @y, align 4
  store i32 %tmp_1, i32* %b, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end, %mainEntry
  %tmp_2 = load i32, i32* %b, align 4
  %cmp = icmp ne i32 %tmp_2, 0
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_3 = load i32, i32* %a, align 4
  %tmp_4 = load i32, i32* @x, align 4
  %add = add nsw i32 %tmp_3, %tmp_4
  %tmp_5 = load i32, i32* %b, align 4
  %cmp6 = icmp sgt i32 %add, %tmp_5
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  %tmp_7 = load i32, i32* %a, align 4
  %tmp_8 = load i32, i32* %b, align 4
  %sub = sub nsw i32 %tmp_7, %tmp_8
  store i32 %sub, i32* %a, align 4
  br label %if.end

if.else:                                          ; preds = %while.body
  %tmp_9 = load i32, i32* %b, align 4
  %tmp_10 = load i32, i32* %a, align 4
  %sub11 = sub nsw i32 %tmp_9, %tmp_10
  store i32 %sub11, i32* %b, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %result = alloca i32, align 4
  %tmp_12 = load i32, i32* %a, align 4
  store i32 %tmp_12, i32* %result, align 4
  %tmp_13 = load i32, i32* %result, align 4
  ret i32 %tmp_13
}
