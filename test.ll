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

while.cond:                                       ; preds = %if.end44, %if.then41, %mainEntry
  %tmp_ = load i32, i32* %count, align 4
  %cmp = icmp slt i32 %tmp_, 8
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %c, align 4
  %tmp_2 = load i32, i32* %d, align 4
  %rem = srem i32 %tmp_1, %tmp_2
  %add = add nsw i32 2, %rem
  %tmp_3 = load i32, i32* %e, align 4
  %tmp_4 = load i32, i32* %f, align 4
  %div = sdiv i32 %tmp_3, %tmp_4
  %sub = sub nsw i32 %add, %div
  store i32 %sub, i32* %tmp, align 4
  %tmp_5 = load i32, i32* %tmp, align 4
  %cmp6 = icmp sgt i32 %tmp_5, 50
  br i1 %cmp6, label %if.then, label %if.else31

if.then:                                          ; preds = %while.body
  %tmp_7 = load i32, i32* %tmp, align 4
  %mul = mul nsw i32 %tmp_7, 13
  %div8 = sdiv i32 %mul, 9
  store i32 %div8, i32* %tmp, align 4
  %tmp_9 = load i32, i32* %tmp, align 4
  %cmp10 = icmp slt i32 %tmp_9, 100
  br i1 %cmp10, label %if.then11, label %if.else

if.then11:                                        ; preds = %if.then
  %tmp_12 = load i32, i32* %j, align 4
  %tmp_13 = load i32, i32* %k, align 4
  %tmp_14 = load i32, i32* %l, align 4
  %mul15 = mul nsw i32 %tmp_13, %tmp_14
  %tmp_16 = load i32, i32* %m, align 4
  %rem17 = srem i32 %mul15, %tmp_16
  %add18 = add nsw i32 %tmp_12, %rem17
  store i32 %add18, i32* %j, align 4
  br label %if.end30

if.else:                                          ; preds = %if.then
  %tmp_19 = load i32, i32* %n, align 4
  %tmp_20 = load i32, i32* %o, align 4
  %tmp_21 = load i32, i32* %p, align 4
  %mul22 = mul nsw i32 %tmp_20, %tmp_21
  %tmp_23 = load i32, i32* %q, align 4
  %div24 = sdiv i32 %mul22, %tmp_23
  %sub25 = sub nsw i32 %tmp_19, %div24
  store i32 %sub25, i32* %n, align 4
  %tmp_26 = load i32, i32* %n, align 4
  %cmp27 = icmp slt i32 %tmp_26, 0
  br i1 %cmp27, label %if.then28, label %if.else29

if.then28:                                        ; preds = %if.else
  br label %while.end

if.else29:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else29
  br label %if.end30

if.end30:                                         ; preds = %if.end, %if.then11
  br label %if.end44

if.else31:                                        ; preds = %while.body
  %tmp_32 = load i32, i32* %r, align 4
  %tmp_33 = load i32, i32* %s, align 4
  %tmp_34 = load i32, i32* %t, align 4
  %sub35 = sub nsw i32 %tmp_33, %tmp_34
  %tmp_36 = load i32, i32* %u, align 4
  %mul37 = mul nsw i32 %sub35, %tmp_36
  %add38 = add nsw i32 %tmp_32, %mul37
  store i32 %add38, i32* %r, align 4
  %tmp_39 = load i32, i32* %r, align 4
  %cmp40 = icmp sgt i32 %tmp_39, 200
  br i1 %cmp40, label %if.then41, label %if.else42

if.then41:                                        ; preds = %if.else31
  br label %while.cond

if.else42:                                        ; preds = %if.else31
  br label %if.end43

if.end43:                                         ; preds = %if.else42
  br label %if.end44

if.end44:                                         ; preds = %if.end43, %if.end30
  %tmp_45 = load i32, i32* %w, align 4
  %tmp_46 = load i32, i32* %x, align 4
  %mul47 = mul nsw i32 %tmp_45, %tmp_46
  %tmp_48 = load i32, i32* %y, align 4
  %rem49 = srem i32 %mul47, %tmp_48
  %tmp_50 = load i32, i32* %z, align 4
  %add51 = add nsw i32 %rem49, %tmp_50
  store i32 %add51, i32* %v, align 4
  %tmp_52 = load i32, i32* %v, align 4
  %div53 = sdiv i32 %tmp_52, 2
  %tmp_54 = load i32, i32* %count, align 4
  %rem55 = srem i32 %tmp_54, 3
  %mul56 = mul nsw i32 %div53, %rem55
  store i32 %mul56, i32* %z, align 4
  %tmp_57 = load i32, i32* %count, align 4
  %add58 = add nsw i32 %tmp_57, 1
  store i32 %add58, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %if.then28, %while.cond
  %tmp_59 = load i32, i32* %tmp, align 4
  %tmp_60 = load i32, i32* %z, align 4
  %add61 = add nsw i32 %tmp_59, %tmp_60
  ret i32 %add61
}
