; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end8, %if.then, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_, 10
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %i, align 4
  %add = add i32 %tmp_1, 1
  store i32 %add, i32* %i, align 4
  %tmp_2 = load i32, i32* %i, align 4
  %rem = srem i32 %tmp_2, 3
  %cmp3 = icmp eq i32 %rem, 0
  br i1 %cmp3, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  br label %while.cond
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_4 = load i32, i32* %i, align 4
  %cmp5 = icmp sgt i32 %tmp_4, 6
  br i1 %cmp5, label %if.then6, label %if.else7

if.then6:                                         ; preds = %if.end
  br label %while.end
  br label %if.end8

if.else7:                                         ; preds = %if.end
  br label %if.end8

if.end8:                                          ; preds = %if.else7, %if.then6
  %tmp_9 = load i32, i32* %sum, align 4
  %tmp_10 = load i32, i32* %i, align 4
  %add11 = add i32 %tmp_9, %tmp_10
  store i32 %add11, i32* %sum, align 4
  br label %while.cond

while.end:                                        ; preds = %if.then6, %while.cond
  %tmp_12 = load i32, i32* %sum, align 4
  ret i32 %tmp_12
  ret i32 0
}
