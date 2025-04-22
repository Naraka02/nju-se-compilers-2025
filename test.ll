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
  %0 = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %0, 10
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %1 = load i32, i32* %i, align 4
  %rem = srem i32 %1, 2
  %cmp1 = icmp eq i32 %rem, 0
  br i1 %cmp1, label %if.then, label %if.else

while.end:                                        ; preds = %while.cond
  call void @do_nothing()
  %2 = load i32, i32* %i, align 4
  %tobool = icmp ne i32 %2, 0
  %lnot = xor i1 %tobool, true
  %zext = zext i1 %lnot to i32
  ret i32 %zext

if.then:                                          ; preds = %while.body
  %3 = load i32, i32* @x, align 4
  %4 = load i32, i32* %i, align 4
  %add = add i32 %3, %4
  store i32 %add, i32* @x, align 4
  br label %if.end

if.else:                                          ; preds = %while.body
  %5 = load i32, i32* @x, align 4
  %6 = load i32, i32* %i, align 4
  %mul = mul i32 %5, %6
  store i32 %mul, i32* @y, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %7 = load i32, i32* %i, align 4
  %add2 = add i32 %7, 1
  store i32 %add2, i32* %i, align 4
  br label %while.cond
}

define i32 @sum(i32 %x, i32 %y) {
sumEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %y.addr = alloca i32, align 4
  store i32 %y, i32* %y.addr, align 4
  store i32 10, i32* %x.addr, align 4
  store i32 20, i32* %y.addr, align 4
  %0 = load i32, i32* %x.addr, align 4
  %1 = load i32, i32* %y.addr, align 4
  %add = add i32 %0, %1
  ret i32 %add
  ret i32 0
}

define void @test() {
testEntry:
  %result = alloca i32, align 4
  %call_sum = call i32 @sum(i32 10, i32 20)
  store i32 %call_sum, i32* %result, align 4
  %0 = load i32, i32* %result, align 4
  %cmp = icmp sgt i32 %0, 10
  br i1 %cmp, label %land.lhs.true, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %1 = load i32, i32* %result, align 4
  %sub = sub i32 %1, 10
  store i32 %sub, i32* %result, align 4
  br label %if.end

if.else:                                          ; preds = %land.lhs.true, %testEntry
  %2 = load i32, i32* %result, align 4
  %cmp5 = icmp slt i32 %2, 20
  br i1 %cmp5, label %if.then2, label %if.else3

if.end:                                           ; preds = %if.end4, %if.then
  ret void

land.lhs.true:                                    ; preds = %testEntry
  %3 = load i32, i32* %result, align 4
  %cmp1 = icmp slt i32 %3, 15
  br i1 %cmp1, label %if.then, label %if.else

if.then2:                                         ; preds = %if.else
  %4 = load i32, i32* %result, align 4
  %add = add i32 %4, 10
  store i32 %add, i32* %result, align 4
  br label %if.end4

if.else3:                                         ; preds = %if.else
  br label %if.end4

if.end4:                                          ; preds = %if.else3, %if.then2
  br label %if.end
}

define i32 @factorial(i32 %n) {
factorialEntry:
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  %0 = load i32, i32* %n.addr, align 4
  %cmp = icmp sle i32 %0, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %factorialEntry
  ret i32 1
  br label %if.end

if.else:                                          ; preds = %factorialEntry
  %1 = load i32, i32* %n.addr, align 4
  %2 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul i32 %1, %call_factorial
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
  %0 = load i32, i32* %num, align 4
  %call_factorial = call i32 @factorial(i32 %0)
  store i32 %call_factorial, i32* %fact, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  %max = alloca i32, align 4
  store i32 10, i32* %max, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %calculateEntry
  %1 = load i32, i32* %count, align 4
  %2 = load i32, i32* %max, align 4
  %cmp = icmp slt i32 %1, %2
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %3 = load i32, i32* %count, align 4
  %add = add i32 %3, 1
  store i32 %add, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret void
}
