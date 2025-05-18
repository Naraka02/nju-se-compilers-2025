; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 15, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 3, i32* %b, align 4
  %c = alloca i32, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tmp_1 = load i32, i32* %b, align 4
  %add = add nsw i32 %tmp_, %tmp_1
  store i32 %add, i32* %c, align 4
  %d = alloca i32, align 4
  %tmp_2 = load i32, i32* %a, align 4
  %tmp_3 = load i32, i32* %b, align 4
  %sub = sub nsw i32 %tmp_2, %tmp_3
  store i32 %sub, i32* %d, align 4
  %e = alloca i32, align 4
  %tmp_4 = load i32, i32* %a, align 4
  %tmp_5 = load i32, i32* %b, align 4
  %mul = mul nsw i32 %tmp_4, %tmp_5
  store i32 %mul, i32* %e, align 4
  %f = alloca i32, align 4
  %tmp_6 = load i32, i32* %a, align 4
  %tmp_7 = load i32, i32* %b, align 4
  %div = sdiv i32 %tmp_6, %tmp_7
  store i32 %div, i32* %f, align 4
  %g = alloca i32, align 4
  %tmp_8 = load i32, i32* %a, align 4
  %tmp_9 = load i32, i32* %b, align 4
  %rem = srem i32 %tmp_8, %tmp_9
  store i32 %rem, i32* %g, align 4
  %m = alloca i32, align 4
  store i32 0, i32* %m, align 4
  %tmp_10 = load i32, i32* %a, align 4
  %tmp_11 = load i32, i32* %b, align 4
  %cmp = icmp sgt i32 %tmp_10, %tmp_11
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  store i32 1, i32* %m, align 4
  br label %if.end

if.else:                                          ; preds = %mainEntry
  store i32 -1, i32* %m, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %n = alloca i32, align 4
  store i32 0, i32* %n, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %if.end
  %tmp_12 = load i32, i32* %n, align 4
  %cmp13 = icmp slt i32 %tmp_12, 5
  br i1 %cmp13, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_14 = load i32, i32* %sum, align 4
  %tmp_15 = load i32, i32* %n, align 4
  %add16 = add nsw i32 %tmp_14, %tmp_15
  store i32 %add16, i32* %sum, align 4
  %tmp_17 = load i32, i32* %n, align 4
  %add18 = add nsw i32 %tmp_17, 1
  store i32 %add18, i32* %n, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %mem_test = alloca i32, align 4
  store i32 0, i32* %mem_test, align 4
  %tmp_19 = load i32, i32* %c, align 4
  store i32 %tmp_19, i32* %mem_test, align 4
  %load_test = alloca i32, align 4
  %tmp_20 = load i32, i32* %mem_test, align 4
  store i32 %tmp_20, i32* %load_test, align 4
  %tmp_21 = load i32, i32* %c, align 4
  %sub22 = sub nsw i32 %tmp_21, 18
  %tmp_23 = load i32, i32* %d, align 4
  %sub24 = sub nsw i32 %tmp_23, 12
  %add25 = add nsw i32 %sub22, %sub24
  %tmp_26 = load i32, i32* %e, align 4
  %sub27 = sub nsw i32 %tmp_26, 45
  %add28 = add nsw i32 %add25, %sub27
  %tmp_29 = load i32, i32* %sum, align 4
  %sub30 = sub nsw i32 %tmp_29, 10
  %add31 = add nsw i32 %add28, %sub30
  %tmp_32 = load i32, i32* %m, align 4
  %sub33 = sub nsw i32 %tmp_32, 1
  %add34 = add nsw i32 %add31, %sub33
  ret i32 %add34
}
