; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20000, i32* %b, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end37, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %tmp_1 = load i32, i32* %a, align 4
  %cmp = icmp slt i32 %tmp_, %tmp_1
  br i1 %cmp, label %while.body, label %while.end40

while.body:                                       ; preds = %while.cond
  %acc = alloca i32, align 4
  %tmp_2 = load i32, i32* %i, align 4
  %mul = mul nsw i32 %tmp_2, 2
  store i32 %mul, i32* %acc, align 4
  br label %while.cond3

while.cond3:                                      ; preds = %if.end32, %if.then30, %while.body
  %tmp_4 = load i32, i32* %acc, align 4
  %tmp_5 = load i32, i32* %b, align 4
  %cmp6 = icmp slt i32 %tmp_4, %tmp_5
  br i1 %cmp6, label %while.body7, label %while.end

while.body7:                                      ; preds = %while.cond3
  %tmp_8 = load i32, i32* %acc, align 4
  %rem = srem i32 %tmp_8, 3
  %cmp9 = icmp eq i32 %rem, 0
  br i1 %cmp9, label %if.then, label %if.else15

if.then:                                          ; preds = %while.body7
  %tmp_10 = load i32, i32* %acc, align 4
  %tmp_11 = load i32, i32* %sum, align 4
  %add = add nsw i32 %tmp_10, %tmp_11
  store i32 %add, i32* %sum, align 4
  %tmp_12 = load i32, i32* %sum, align 4
  %cmp13 = icmp sgt i32 %tmp_12, 1000
  br i1 %cmp13, label %if.then14, label %if.else

if.then14:                                        ; preds = %if.then
  br label %while.end

if.else:                                          ; preds = %if.then
  br label %if.end

if.end:                                           ; preds = %if.else
  br label %if.end26

if.else15:                                        ; preds = %while.body7
  %tmp_16 = load i32, i32* %b, align 4
  %rem17 = srem i32 %tmp_16, 2
  %cmp18 = icmp eq i32 %rem17, 0
  br i1 %cmp18, label %if.then19, label %if.else22

if.then19:                                        ; preds = %if.else15
  %tmp_20 = load i32, i32* %acc, align 4
  %add21 = add nsw i32 %tmp_20, 1
  store i32 %add21, i32* %acc, align 4
  br label %if.end25

if.else22:                                        ; preds = %if.else15
  %tmp_23 = load i32, i32* %acc, align 4
  %add24 = add nsw i32 %tmp_23, 2
  store i32 %add24, i32* %acc, align 4
  br label %if.end25

if.end25:                                         ; preds = %if.else22, %if.then19
  br label %if.end26

if.end26:                                         ; preds = %if.end25, %if.end
  %tmp_27 = load i32, i32* %i, align 4
  %rem28 = srem i32 %tmp_27, 5
  %cmp29 = icmp eq i32 %rem28, 0
  br i1 %cmp29, label %if.then30, label %if.else31

if.then30:                                        ; preds = %if.end26
  br label %while.cond3

if.else31:                                        ; preds = %if.end26
  br label %if.end32

if.end32:                                         ; preds = %if.else31
  br label %while.cond3

while.end:                                        ; preds = %if.then14, %while.cond3
  %tmp_33 = load i32, i32* %acc, align 4
  %cmp34 = icmp sgt i32 %tmp_33, 50
  br i1 %cmp34, label %if.then35, label %if.else36

if.then35:                                        ; preds = %while.end
  store i32 0, i32* %acc, align 4
  br label %if.end37

if.else36:                                        ; preds = %while.end
  br label %if.end37

if.end37:                                         ; preds = %if.else36, %if.then35
  %tmp_38 = load i32, i32* %i, align 4
  %add39 = add nsw i32 %tmp_38, 1
  store i32 %add39, i32* %i, align 4
  br label %while.cond

while.end40:                                      ; preds = %while.cond
  %tmp_41 = load i32, i32* %sum, align 4
  ret i32 %tmp_41
}
