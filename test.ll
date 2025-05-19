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

while.cond:                                       ; preds = %if.end47, %if.then44, %mainEntry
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
  br i1 %cmp8, label %if.then, label %if.else34

if.then:                                          ; preds = %while.body
  %tmp_9 = load i32, i32* %tmp, align 4
  %mul10 = mul nsw i32 %tmp_9, 13
  %div11 = sdiv i32 %mul10, 9
  store i32 %div11, i32* %tmp, align 4
  %tmp_12 = load i32, i32* %tmp, align 4
  %cmp13 = icmp slt i32 %tmp_12, 100
  br i1 %cmp13, label %if.then14, label %if.else

if.then14:                                        ; preds = %if.then
  %tmp_15 = load i32, i32* %j, align 4
  %tmp_16 = load i32, i32* %k, align 4
  %tmp_17 = load i32, i32* %l, align 4
  %mul18 = mul nsw i32 %tmp_16, %tmp_17
  %tmp_19 = load i32, i32* %m, align 4
  %rem20 = srem i32 %mul18, %tmp_19
  %add21 = add nsw i32 %tmp_15, %rem20
  store i32 %add21, i32* %j, align 4
  br label %if.end33

if.else:                                          ; preds = %if.then
  %tmp_22 = load i32, i32* %n, align 4
  %tmp_23 = load i32, i32* %o, align 4
  %tmp_24 = load i32, i32* %p, align 4
  %mul25 = mul nsw i32 %tmp_23, %tmp_24
  %tmp_26 = load i32, i32* %q, align 4
  %div27 = sdiv i32 %mul25, %tmp_26
  %sub28 = sub nsw i32 %tmp_22, %div27
  store i32 %sub28, i32* %n, align 4
  %tmp_29 = load i32, i32* %n, align 4
  %cmp30 = icmp slt i32 %tmp_29, 0
  br i1 %cmp30, label %if.then31, label %if.else32

if.then31:                                        ; preds = %if.else
  br label %while.end

if.else32:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else32
  br label %if.end33

if.end33:                                         ; preds = %if.end, %if.then14
  br label %if.end47

if.else34:                                        ; preds = %while.body
  %tmp_35 = load i32, i32* %r, align 4
  %tmp_36 = load i32, i32* %s, align 4
  %tmp_37 = load i32, i32* %t, align 4
  %sub38 = sub nsw i32 %tmp_36, %tmp_37
  %tmp_39 = load i32, i32* %u, align 4
  %mul40 = mul nsw i32 %sub38, %tmp_39
  %add41 = add nsw i32 %tmp_35, %mul40
  store i32 %add41, i32* %r, align 4
  %tmp_42 = load i32, i32* %r, align 4
  %cmp43 = icmp sgt i32 %tmp_42, 200
  br i1 %cmp43, label %if.then44, label %if.else45

if.then44:                                        ; preds = %if.else34
  br label %while.cond

if.else45:                                        ; preds = %if.else34
  br label %if.end46

if.end46:                                         ; preds = %if.else45
  br label %if.end47

if.end47:                                         ; preds = %if.end46, %if.end33
  %tmp_48 = load i32, i32* %w, align 4
  %tmp_49 = load i32, i32* %x, align 4
  %mul50 = mul nsw i32 %tmp_48, %tmp_49
  %tmp_51 = load i32, i32* %y, align 4
  %rem52 = srem i32 %mul50, %tmp_51
  %tmp_53 = load i32, i32* %z, align 4
  %add54 = add nsw i32 %rem52, %tmp_53
  store i32 %add54, i32* %v, align 4
  %tmp_55 = load i32, i32* %v, align 4
  %div56 = sdiv i32 %tmp_55, 2
  %tmp_57 = load i32, i32* %count, align 4
  %rem58 = srem i32 %tmp_57, 3
  %mul59 = mul nsw i32 %div56, %rem58
  store i32 %mul59, i32* %z, align 4
  %tmp_60 = load i32, i32* %count, align 4
  %add61 = add nsw i32 %tmp_60, 1
  store i32 %add61, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %if.then31, %while.cond
  %tmp_62 = load i32, i32* %tmp, align 4
  %tmp_63 = load i32, i32* %z, align 4
  %add64 = add nsw i32 %tmp_62, %tmp_63
  ret i32 %add64
}
