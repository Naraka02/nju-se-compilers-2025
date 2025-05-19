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

while.cond:                                       ; preds = %if.end40, %if.then37, %mainEntry
  %tmp_ = load i32, i32* %count, align 4
  %cmp = icmp slt i32 %tmp_, 8
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %e, align 4
  %tmp_2 = load i32, i32* %f, align 4
  %div = sdiv i32 %tmp_1, %tmp_2
  %sub = sub nsw i32 5, %div
  store i32 %sub, i32* %tmp, align 4
  %tmp_3 = load i32, i32* %tmp, align 4
  %cmp4 = icmp sgt i32 %tmp_3, 50
  br i1 %cmp4, label %if.then, label %if.else27

if.then:                                          ; preds = %while.body
  %tmp_5 = load i32, i32* %tmp, align 4
  %mul = mul nsw i32 %tmp_5, 13
  %div6 = sdiv i32 %mul, 9
  store i32 %div6, i32* %tmp, align 4
  %tmp_7 = load i32, i32* %tmp, align 4
  %cmp8 = icmp slt i32 %tmp_7, 100
  br i1 %cmp8, label %if.then9, label %if.else

if.then9:                                         ; preds = %if.then
  %tmp_10 = load i32, i32* %j, align 4
  %tmp_11 = load i32, i32* %k, align 4
  %tmp_12 = load i32, i32* %l, align 4
  %mul13 = mul nsw i32 %tmp_11, %tmp_12
  %tmp_14 = load i32, i32* %m, align 4
  %rem = srem i32 %mul13, %tmp_14
  %add = add nsw i32 %tmp_10, %rem
  store i32 %add, i32* %j, align 4
  br label %if.end26

if.else:                                          ; preds = %if.then
  %tmp_15 = load i32, i32* %n, align 4
  %tmp_16 = load i32, i32* %o, align 4
  %tmp_17 = load i32, i32* %p, align 4
  %mul18 = mul nsw i32 %tmp_16, %tmp_17
  %tmp_19 = load i32, i32* %q, align 4
  %div20 = sdiv i32 %mul18, %tmp_19
  %sub21 = sub nsw i32 %tmp_15, %div20
  store i32 %sub21, i32* %n, align 4
  %tmp_22 = load i32, i32* %n, align 4
  %cmp23 = icmp slt i32 %tmp_22, 0
  br i1 %cmp23, label %if.then24, label %if.else25

if.then24:                                        ; preds = %if.else
  br label %while.end

if.else25:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else25
  br label %if.end26

if.end26:                                         ; preds = %if.end, %if.then9
  br label %if.end40

if.else27:                                        ; preds = %while.body
  %tmp_28 = load i32, i32* %r, align 4
  %tmp_29 = load i32, i32* %s, align 4
  %tmp_30 = load i32, i32* %t, align 4
  %sub31 = sub nsw i32 %tmp_29, %tmp_30
  %tmp_32 = load i32, i32* %u, align 4
  %mul33 = mul nsw i32 %sub31, %tmp_32
  %add34 = add nsw i32 %tmp_28, %mul33
  store i32 %add34, i32* %r, align 4
  %tmp_35 = load i32, i32* %r, align 4
  %cmp36 = icmp sgt i32 %tmp_35, 200
  br i1 %cmp36, label %if.then37, label %if.else38

if.then37:                                        ; preds = %if.else27
  br label %while.cond

if.else38:                                        ; preds = %if.else27
  br label %if.end39

if.end39:                                         ; preds = %if.else38
  br label %if.end40

if.end40:                                         ; preds = %if.end39, %if.end26
  %tmp_41 = load i32, i32* %w, align 4
  %tmp_42 = load i32, i32* %x, align 4
  %mul43 = mul nsw i32 %tmp_41, %tmp_42
  %tmp_44 = load i32, i32* %y, align 4
  %rem45 = srem i32 %mul43, %tmp_44
  %tmp_46 = load i32, i32* %z, align 4
  %add47 = add nsw i32 %rem45, %tmp_46
  store i32 %add47, i32* %v, align 4
  %tmp_48 = load i32, i32* %v, align 4
  %div49 = sdiv i32 %tmp_48, 2
  %tmp_50 = load i32, i32* %count, align 4
  %rem51 = srem i32 %tmp_50, 3
  %mul52 = mul nsw i32 %div49, %rem51
  store i32 %mul52, i32* %z, align 4
  %tmp_53 = load i32, i32* %count, align 4
  %add54 = add nsw i32 %tmp_53, 1
  store i32 %add54, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %if.then24, %while.cond
  %tmp_55 = load i32, i32* %tmp, align 4
  %tmp_56 = load i32, i32* %z, align 4
  %add57 = add nsw i32 %tmp_55, %tmp_56
  ret i32 %add57
}
