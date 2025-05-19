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

while.cond:                                       ; preds = %if.end51, %if.then48, %mainEntry
  %tmp_ = load i32, i32* %count, align 4
  %cmp = icmp slt i32 %tmp_, 1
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
  br i1 %cmp8, label %if.then, label %if.else38

if.then:                                          ; preds = %while.body
  %tmp_9 = load i32, i32* %tmp, align 4
  %tmp_10 = load i32, i32* %g, align 4
  %tmp_11 = load i32, i32* %h, align 4
  %add12 = add nsw i32 %tmp_10, %tmp_11
  %mul13 = mul nsw i32 %tmp_9, %add12
  %tmp_14 = load i32, i32* %i, align 4
  %div15 = sdiv i32 %mul13, %tmp_14
  store i32 %div15, i32* %tmp, align 4
  %tmp_16 = load i32, i32* %tmp, align 4
  %cmp17 = icmp slt i32 %tmp_16, 100
  br i1 %cmp17, label %if.then18, label %if.else

if.then18:                                        ; preds = %if.then
  %tmp_19 = load i32, i32* %j, align 4
  %tmp_20 = load i32, i32* %k, align 4
  %tmp_21 = load i32, i32* %l, align 4
  %mul22 = mul nsw i32 %tmp_20, %tmp_21
  %tmp_23 = load i32, i32* %m, align 4
  %rem24 = srem i32 %mul22, %tmp_23
  %add25 = add nsw i32 %tmp_19, %rem24
  store i32 %add25, i32* %j, align 4
  br label %if.end37

if.else:                                          ; preds = %if.then
  %tmp_26 = load i32, i32* %n, align 4
  %tmp_27 = load i32, i32* %o, align 4
  %tmp_28 = load i32, i32* %p, align 4
  %mul29 = mul nsw i32 %tmp_27, %tmp_28
  %tmp_30 = load i32, i32* %q, align 4
  %div31 = sdiv i32 %mul29, %tmp_30
  %sub32 = sub nsw i32 %tmp_26, %div31
  store i32 %sub32, i32* %n, align 4
  %tmp_33 = load i32, i32* %n, align 4
  %cmp34 = icmp slt i32 %tmp_33, 0
  br i1 %cmp34, label %if.then35, label %if.else36

if.then35:                                        ; preds = %if.else
  br label %while.end

if.else36:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else36
  br label %if.end37

if.end37:                                         ; preds = %if.end, %if.then18
  br label %if.end51

if.else38:                                        ; preds = %while.body
  %tmp_39 = load i32, i32* %r, align 4
  %tmp_40 = load i32, i32* %s, align 4
  %tmp_41 = load i32, i32* %t, align 4
  %sub42 = sub nsw i32 %tmp_40, %tmp_41
  %tmp_43 = load i32, i32* %u, align 4
  %mul44 = mul nsw i32 %sub42, %tmp_43
  %add45 = add nsw i32 %tmp_39, %mul44
  store i32 %add45, i32* %r, align 4
  %tmp_46 = load i32, i32* %r, align 4
  %cmp47 = icmp sgt i32 %tmp_46, 200
  br i1 %cmp47, label %if.then48, label %if.else49

if.then48:                                        ; preds = %if.else38
  br label %while.cond

if.else49:                                        ; preds = %if.else38
  br label %if.end50

if.end50:                                         ; preds = %if.else49
  br label %if.end51

if.end51:                                         ; preds = %if.end50, %if.end37
  %tmp_52 = load i32, i32* %w, align 4
  %tmp_53 = load i32, i32* %x, align 4
  %mul54 = mul nsw i32 %tmp_52, %tmp_53
  %tmp_55 = load i32, i32* %y, align 4
  %rem56 = srem i32 %mul54, %tmp_55
  %tmp_57 = load i32, i32* %z, align 4
  %add58 = add nsw i32 %rem56, %tmp_57
  store i32 %add58, i32* %v, align 4
  %tmp_59 = load i32, i32* %v, align 4
  %div60 = sdiv i32 %tmp_59, 2
  %tmp_61 = load i32, i32* %count, align 4
  %rem62 = srem i32 %tmp_61, 3
  %mul63 = mul nsw i32 %div60, %rem62
  store i32 %mul63, i32* %z, align 4
  %tmp_64 = load i32, i32* %count, align 4
  %add65 = add nsw i32 %tmp_64, 1
  store i32 %add65, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %if.then35, %while.cond
  %tmp_66 = load i32, i32* %tmp, align 4
  %tmp_67 = load i32, i32* %z, align 4
  %add68 = add nsw i32 %tmp_66, %tmp_67
  ret i32 %add68
}
