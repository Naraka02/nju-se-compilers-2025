; ModuleID = 'module'
source_filename = "module"

@a = global i32 10
@b = global i32 20
@x = global i32 5
@y = global i32 10

define void @do_nothing() {
do_nothingEntry:
  ret void
}

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_, 10
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %i, align 4
  %rem = srem i32 %tmp_1, 2
  %cmp2 = icmp eq i32 %rem, 0
  br i1 %cmp2, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  %tmp_3 = load i32, i32* @x, align 4
  %tmp_4 = load i32, i32* %i, align 4
  %add = add i32 %tmp_3, %tmp_4
  store i32 %add, i32* @x, align 4
  br label %if.end

if.else:                                          ; preds = %while.body
  %tmp_5 = load i32, i32* @x, align 4
  %tmp_6 = load i32, i32* %i, align 4
  %mul = mul i32 %tmp_5, %tmp_6
  store i32 %mul, i32* @y, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_7 = load i32, i32* %i, align 4
  %add8 = add i32 %tmp_7, 1
  store i32 %add8, i32* %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  call void @do_nothing()
  %tmp_9 = load i32, i32* %i, align 4
  %tobool = icmp ne i32 %tmp_9, 0
  %lnot = xor i1 %tobool, true
  %zext = zext i1 %lnot to i32
  ret i32 %zext
}

define i32 @sum(i32 %x, i32 %y) {
sumEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %y.addr = alloca i32, align 4
  store i32 %y, i32* %y.addr, align 4
  store i32 10, i32* %x.addr, align 4
  store i32 20, i32* %y.addr, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  %tmp_1 = load i32, i32* %y.addr, align 4
  %add = add i32 %tmp_, %tmp_1
  ret i32 %add
}

define void @test() {
testEntry:
  %result = alloca i32, align 4
  %tmp_ = load i32, i32* @a, align 4
  %tmp_1 = load i32, i32* @b, align 4
  %call_sum = call i32 @sum(i32 %tmp_, i32 %tmp_1)
  store i32 %call_sum, i32* %result, align 4
  %tmp_2 = load i32, i32* %result, align 4
  %cmp = icmp sgt i32 %tmp_2, 10
  br i1 %cmp, label %land.lhs.true, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %tmp_5 = load i32, i32* %result, align 4
  %sub = sub i32 %tmp_5, 10
  store i32 %sub, i32* %result, align 4
  br label %if.end11

land.lhs.true:                                    ; preds = %testEntry
  %tmp_3 = load i32, i32* %result, align 4
  %cmp4 = icmp slt i32 %tmp_3, 15
  br i1 %cmp4, label %if.then, label %if.else

if.else:                                          ; preds = %land.lhs.true, %testEntry
  %tmp_7 = load i32, i32* %result, align 4
  %cmp8 = icmp slt i32 %tmp_7, 20
  br i1 %cmp8, label %if.then6, label %if.else10

if.then6:                                         ; preds = %if.else
  %tmp_9 = load i32, i32* %result, align 4
  %add = add i32 %tmp_9, 10
  store i32 %add, i32* %result, align 4
  br label %if.end

if.else10:                                        ; preds = %if.else
  br label %if.end

if.end:                                           ; preds = %if.else10, %if.then6
  br label %if.end11

if.end11:                                         ; preds = %if.end, %if.then
  ret void
}

define i32 @factorial(i32 %n) {
factorialEntry:
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  %tmp_ = load i32, i32* %n.addr, align 4
  %cmp = icmp sle i32 %tmp_, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %factorialEntry
  ret i32 1
  br label %if.end

if.else:                                          ; preds = %factorialEntry
  %tmp_1 = load i32, i32* %n.addr, align 4
  %tmp_2 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %tmp_2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul i32 %tmp_1, %call_factorial
  ret i32 %mul
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 0
}

define void @calculate() {
calculateEntry:
  %num = alloca i32, align 4
  store i32 5, i32* %num, align 4
  %fact = alloca i32, align 4
  %tmp_ = load i32, i32* %num, align 4
  %call_factorial = call i32 @factorial(i32 %tmp_)
  store i32 %call_factorial, i32* %fact, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  %max = alloca i32, align 4
  store i32 10, i32* %max, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %calculateEntry
  %tmp_1 = load i32, i32* %count, align 4
  %tmp_2 = load i32, i32* %max, align 4
  %cmp = icmp slt i32 %tmp_1, %tmp_2
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_3 = load i32, i32* %count, align 4
  %add = add i32 %tmp_3, 1
  store i32 %add, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret void
}
