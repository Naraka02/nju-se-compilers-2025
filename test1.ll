; ModuleID = 'module'
source_filename = "module"

define i32 @max(i32 %x, i32 %y) {
maxEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %y.addr = alloca i32, align 4
  store i32 %y, i32* %y.addr, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  %tmp_1 = load i32, i32* %y.addr, align 4
  %cmp = icmp sgt i32 %tmp_, %tmp_1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %maxEntry
  %tmp_2 = load i32, i32* %x.addr, align 4
  ret i32 %tmp_2
  br label %if.end

if.else:                                          ; preds = %maxEntry
  %tmp_3 = load i32, i32* %y.addr, align 4
  ret i32 %tmp_3
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 0
}

define i32 @gcd(i32 %a, i32 %b) {
gcdEntry:
  %a.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  %b.addr = alloca i32, align 4
  store i32 %b, i32* %b.addr, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %gcdEntry
  %tmp_ = load i32, i32* %b.addr, align 4
  %tobool = icmp ne i32 %tmp_, 0
  br i1 %tobool, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %r = alloca i32, align 4
  %tmp_1 = load i32, i32* %a.addr, align 4
  %tmp_2 = load i32, i32* %b.addr, align 4
  %rem = srem i32 %tmp_1, %tmp_2
  store i32 %rem, i32* %r, align 4
  %tmp_3 = load i32, i32* %b.addr, align 4
  store i32 %tmp_3, i32* %a.addr, align 4
  %tmp_4 = load i32, i32* %r, align 4
  store i32 %tmp_4, i32* %b.addr, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_5 = load i32, i32* %a.addr, align 4
  ret i32 %tmp_5
}

define i32 @main() {
mainEntry:
  %call_gcd = call i32 @gcd(i32 7, i32 2)
  %call_gcd1 = call i32 @gcd(i32 18, i32 12)
  %call_max = call i32 @max(i32 %call_gcd, i32 %call_gcd1)
  ret i32 %call_max
  ret i32 0
}
