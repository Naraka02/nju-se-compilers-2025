; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 2, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 3, i32* %c, align 4
  %d = alloca i32, align 4
  store i32 4, i32* %d, align 4
  %e = alloca i32, align 4
  store i32 5, i32* %e, align 4
  %f = alloca i32, align 4
  store i32 6, i32* %f, align 4
  %g = alloca i32, align 4
  store i32 7, i32* %g, align 4
  %h = alloca i32, align 4
  store i32 8, i32* %h, align 4
  %i = alloca i32, align 4
  store i32 9, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 10, i32* %j, align 4
  %k = alloca i32, align 4
  store i32 11, i32* %k, align 4
  %l = alloca i32, align 4
  store i32 12, i32* %l, align 4
  %m = alloca i32, align 4
  store i32 13, i32* %m, align 4
  %n = alloca i32, align 4
  store i32 14, i32* %n, align 4
  %o = alloca i32, align 4
  store i32 15, i32* %o, align 4
  %p = alloca i32, align 4
  store i32 16, i32* %p, align 4
  %q = alloca i32, align 4
  store i32 17, i32* %q, align 4
  %r = alloca i32, align 4
  store i32 18, i32* %r, align 4
  %s = alloca i32, align 4
  store i32 19, i32* %s, align 4
  %t = alloca i32, align 4
  store i32 20, i32* %t, align 4
  %u = alloca i32, align 4
  store i32 21, i32* %u, align 4
  %v = alloca i32, align 4
  store i32 22, i32* %v, align 4
  %w = alloca i32, align 4
  store i32 23, i32* %w, align 4
  %x = alloca i32, align 4
  store i32 24, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 25, i32* %y, align 4
  %z = alloca i32, align 4
  store i32 26, i32* %z, align 4
  %tmp = alloca i32, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end48, %if.then45, %mainEntry
  %tmp_ = load i32, i32* %count, align 4
  %cmp = icmp slt i32 %tmp_, 8
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %a, align 4
  %tmp_2 = load i32, i32* %b, align 4
  %mul = mul nsw i32 %tmp_1, %tmp_2
  %tmp_3 = load i32, i32* %c, align 4
  %tmp_4 = load i32, i32* %d, align 4
  %rem = srem i32 %tmp_3, %tmp_4
  %add = add nsw i32 %mul, %rem
  %tmp_5 = load i32, i32* %e, align 4
  %tmp_6 = load i32, i32* %f, align 4
  %div = sdiv i32 %tmp_5, %tmp_6
  %sub = sub nsw i32 %add, %div
  store i32 %sub, i32* %tmp, align 4
  %tmp_7 = load i32, i32* %tmp, align 4
  %cmp8 = icmp sgt i32 %tmp_7, 50
  br i1 %cmp8, label %if.then, label %if.else35

if.then:                                          ; preds = %while.body
  %tmp_9 = load i32, i32* %tmp, align 4
  %mul10 = mul nsw i32 %tmp_9, 13
  %tmp_11 = load i32, i32* %i, align 4
  %div12 = sdiv i32 %mul10, %tmp_11
  store i32 %div12, i32* %tmp, align 4
  %tmp_13 = load i32, i32* %tmp, align 4
  %cmp14 = icmp slt i32 %tmp_13, 100
  br i1 %cmp14, label %if.then15, label %if.else

if.then15:                                        ; preds = %if.then
  %tmp_16 = load i32, i32* %j, align 4
  %tmp_17 = load i32, i32* %k, align 4
  %tmp_18 = load i32, i32* %l, align 4
  %mul19 = mul nsw i32 %tmp_17, %tmp_18
  %tmp_20 = load i32, i32* %m, align 4
  %rem21 = srem i32 %mul19, %tmp_20
  %add22 = add nsw i32 %tmp_16, %rem21
  store i32 %add22, i32* %j, align 4
  br label %if.end34

if.else:                                          ; preds = %if.then
  %tmp_23 = load i32, i32* %n, align 4
  %tmp_24 = load i32, i32* %o, align 4
  %tmp_25 = load i32, i32* %p, align 4
  %mul26 = mul nsw i32 %tmp_24, %tmp_25
  %tmp_27 = load i32, i32* %q, align 4
  %div28 = sdiv i32 %mul26, %tmp_27
  %sub29 = sub nsw i32 %tmp_23, %div28
  store i32 %sub29, i32* %n, align 4
  %tmp_30 = load i32, i32* %n, align 4
  %cmp31 = icmp slt i32 %tmp_30, 0
  br i1 %cmp31, label %if.then32, label %if.else33

if.then32:                                        ; preds = %if.else
  br label %while.end

if.else33:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else33
  br label %if.end34

if.end34:                                         ; preds = %if.end, %if.then15
  br label %if.end48

if.else35:                                        ; preds = %while.body
  %tmp_36 = load i32, i32* %r, align 4
  %tmp_37 = load i32, i32* %s, align 4
  %tmp_38 = load i32, i32* %t, align 4
  %sub39 = sub nsw i32 %tmp_37, %tmp_38
  %tmp_40 = load i32, i32* %u, align 4
  %mul41 = mul nsw i32 %sub39, %tmp_40
  %add42 = add nsw i32 %tmp_36, %mul41
  store i32 %add42, i32* %r, align 4
  %tmp_43 = load i32, i32* %r, align 4
  %cmp44 = icmp sgt i32 %tmp_43, 200
  br i1 %cmp44, label %if.then45, label %if.else46

if.then45:                                        ; preds = %if.else35
  br label %while.cond

if.else46:                                        ; preds = %if.else35
  br label %if.end47

if.end47:                                         ; preds = %if.else46
  br label %if.end48

if.end48:                                         ; preds = %if.end47, %if.end34
  %tmp_49 = load i32, i32* %w, align 4
  %tmp_50 = load i32, i32* %x, align 4
  %mul51 = mul nsw i32 %tmp_49, %tmp_50
  %tmp_52 = load i32, i32* %y, align 4
  %rem53 = srem i32 %mul51, %tmp_52
  %tmp_54 = load i32, i32* %z, align 4
  %add55 = add nsw i32 %rem53, %tmp_54
  store i32 %add55, i32* %v, align 4
  %tmp_56 = load i32, i32* %v, align 4
  %div57 = sdiv i32 %tmp_56, 2
  %tmp_58 = load i32, i32* %count, align 4
  %rem59 = srem i32 %tmp_58, 3
  %mul60 = mul nsw i32 %div57, %rem59
  store i32 %mul60, i32* %z, align 4
  %tmp_61 = load i32, i32* %count, align 4
  %add62 = add nsw i32 %tmp_61, 1
  store i32 %add62, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %if.then32, %while.cond
  %tmp_63 = load i32, i32* %tmp, align 4
  %tmp_64 = load i32, i32* %z, align 4
  %add65 = add nsw i32 %tmp_63, %tmp_64
  ret i32 %add65
}
