; ModuleID = 'module'
source_filename = "module"

@BASE = global i32 10
@globalCounter = global i32 0

define i32 @power(i32 %base, i32 %exponent) {
powerEntry:
  %base.addr = alloca i32, align 4
  store i32 %base, i32* %base.addr, align 4
  %exponent.addr = alloca i32, align 4
  store i32 %exponent, i32* %exponent.addr, align 4
  %result = alloca i32, align 4
  store i32 1, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end, %powerEntry
  %tmp_ = load i32, i32* %i, align 4
  %tmp_1 = load i32, i32* %exponent.addr, align 4
  %cmp = icmp slt i32 %tmp_, %tmp_1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_2 = load i32, i32* %result, align 4
  %tmp_3 = load i32, i32* %base.addr, align 4
  %mul = mul i32 %tmp_2, %tmp_3
  store i32 %mul, i32* %result, align 4
  %tmp_4 = load i32, i32* %i, align 4
  %add = add i32 %tmp_4, 1
  store i32 %add, i32* %i, align 4
  %tmp_5 = load i32, i32* %result, align 4
  %cmp6 = icmp sgt i32 %tmp_5, 1000
  br i1 %cmp6, label %if.then, label %if.else

while.end:                                        ; preds = %while.cond
  %tmp_8 = load i32, i32* %result, align 4
  ret i32 %tmp_8

if.then:                                          ; preds = %while.body
  %tmp_7 = load i32, i32* %result, align 4
  ret i32 %tmp_7
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond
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
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_1 = load i32, i32* %n.addr, align 4
  %tmp_2 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %tmp_2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul i32 %tmp_1, %call_factorial
  ret i32 %mul
}

define i32 @fibonacci(i32 %n) {
fibonacciEntry:
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  %tmp_ = load i32, i32* @globalCounter, align 4
  %add = add i32 %tmp_, 1
  store i32 %add, i32* @globalCounter, align 4
  %tmp_1 = load i32, i32* %n.addr, align 4
  %cmp = icmp sle i32 %tmp_1, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %fibonacciEntry
  %tmp_2 = load i32, i32* %n.addr, align 4
  ret i32 %tmp_2
  br label %if.end

if.else:                                          ; preds = %fibonacciEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_3 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %tmp_3, 1
  %call_fibonacci = call i32 @fibonacci(i32 %sub)
  %tmp_4 = load i32, i32* %n.addr, align 4
  %sub5 = sub i32 %tmp_4, 2
  %call_fibonacci6 = call i32 @fibonacci(i32 %sub5)
  %add7 = add i32 %call_fibonacci, %call_fibonacci6
  ret i32 %add7
}

define i32 @complexCalculation(i32 %x, i32 %y) {
complexCalculationEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %y.addr = alloca i32, align 4
  store i32 %y, i32* %y.addr, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  %tmp_1 = load i32, i32* %y.addr, align 4
  %cmp = icmp sgt i32 %tmp_, %tmp_1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %complexCalculationEntry
  %tmp_2 = load i32, i32* %x.addr, align 4
  %call_power = call i32 @power(i32 %tmp_2, i32 2)
  %tmp_3 = load i32, i32* %y.addr, align 4
  %call_power4 = call i32 @power(i32 %tmp_3, i32 2)
  %sub = sub i32 %call_power, %call_power4
  store i32 %sub, i32* %result, align 4
  br label %if.end

if.else:                                          ; preds = %complexCalculationEntry
  %tmp_8 = load i32, i32* %x.addr, align 4
  %tmp_9 = load i32, i32* %y.addr, align 4
  %cmp10 = icmp slt i32 %tmp_8, %tmp_9
  br i1 %cmp10, label %if.then5, label %if.else6

if.end:                                           ; preds = %if.end7, %if.then
  br label %while.cond

if.then5:                                         ; preds = %if.else
  %tmp_11 = load i32, i32* %y.addr, align 4
  %tmp_12 = load i32, i32* %x.addr, align 4
  %sub13 = sub i32 %tmp_11, %tmp_12
  %call_factorial = call i32 @factorial(i32 %sub13)
  store i32 %call_factorial, i32* %result, align 4
  br label %if.end7

if.else6:                                         ; preds = %if.else
  %tmp_14 = load i32, i32* %x.addr, align 4
  %tmp_15 = load i32, i32* %y.addr, align 4
  %mul = mul i32 %tmp_14, %tmp_15
  %add = add i32 %mul, 10
  store i32 %add, i32* %result, align 4
  br label %if.end7

if.end7:                                          ; preds = %if.else6, %if.then5
  br label %if.end

while.cond:                                       ; preds = %if.end22, %if.end
  %tmp_16 = load i32, i32* %result, align 4
  %cmp17 = icmp sgt i32 %tmp_16, 10
  br i1 %cmp17, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_18 = load i32, i32* %result, align 4
  %sub19 = sub i32 %tmp_18, 10
  store i32 %sub19, i32* %result, align 4
  %tmp_23 = load i32, i32* %result, align 4
  %cmp24 = icmp slt i32 %tmp_23, 5
  br i1 %cmp24, label %if.then20, label %if.else21

while.end:                                        ; preds = %if.then20, %while.cond
  %tmp_25 = load i32, i32* %result, align 4
  ret i32 %tmp_25

if.then20:                                        ; preds = %while.body
  br label %while.end
  br label %if.end22

if.else21:                                        ; preds = %while.body
  br label %if.end22

if.end22:                                         ; preds = %if.else21, %if.then20
  br label %while.cond
}

define void @nestedScopesTest() {
nestedScopesTestEntry:
  %a = alloca i32, align 4
  store i32 5, i32* %a, align 4
  %b = alloca i32, align 4
  %tmp_ = load i32, i32* %a, align 4
  %add = add i32 %tmp_, 3
  store i32 %add, i32* %b, align 4
  %a1 = alloca i32, align 4
  %tmp_2 = load i32, i32* %b, align 4
  %mul = mul i32 %tmp_2, 2
  store i32 %mul, i32* %a1, align 4
  %tmp_3 = load i32, i32* %a1, align 4
  %tmp_4 = load i32, i32* %b, align 4
  %cmp = icmp sgt i32 %tmp_3, %tmp_4
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %nestedScopesTestEntry
  %tmp_5 = load i32, i32* %a1, align 4
  %tmp_6 = load i32, i32* %b, align 4
  %sub = sub i32 %tmp_5, %tmp_6
  store i32 %sub, i32* %b, align 4
  br label %if.end

if.else:                                          ; preds = %nestedScopesTestEntry
  %tmp_7 = load i32, i32* %b, align 4
  %tmp_8 = load i32, i32* %a1, align 4
  %sub9 = sub i32 %tmp_7, %tmp_8
  store i32 %sub9, i32* %b, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_10 = load i32, i32* %b, align 4
  %add11 = add i32 %tmp_10, 1
  store i32 %add11, i32* %a, align 4
  %tmp_12 = load i32, i32* @globalCounter, align 4
  %tmp_13 = load i32, i32* %a, align 4
  %add14 = add i32 %tmp_12, %tmp_13
  store i32 %add14, i32* @globalCounter, align 4
  ret void
}

define i32 @main() {
mainEntry:
  %testResults = alloca i32, align 4
  store i32 0, i32* %testResults, align 4
  %fib = alloca i32, align 4
  %call_fibonacci = call i32 @fibonacci(i32 5)
  store i32 %call_fibonacci, i32* %fib, align 4
  %tmp_ = load i32, i32* %testResults, align 4
  %tmp_1 = load i32, i32* %fib, align 4
  %add = add i32 %tmp_, %tmp_1
  store i32 %add, i32* %testResults, align 4
  %calc = alloca i32, align 4
  %call_complexCalculation = call i32 @complexCalculation(i32 3, i32 5)
  store i32 %call_complexCalculation, i32* %calc, align 4
  %tmp_2 = load i32, i32* %testResults, align 4
  %tmp_3 = load i32, i32* %calc, align 4
  %add4 = add i32 %tmp_2, %tmp_3
  store i32 %add4, i32* %testResults, align 4
  call void @nestedScopesTest()
  %tmp_5 = load i32, i32* %testResults, align 4
  %tmp_6 = load i32, i32* @globalCounter, align 4
  %add7 = add i32 %tmp_5, %tmp_6
  store i32 %add7, i32* %testResults, align 4
  %pow = alloca i32, align 4
  %call_power = call i32 @power(i32 2, i32 5)
  store i32 %call_power, i32* %pow, align 4
  %tmp_8 = load i32, i32* %testResults, align 4
  %tmp_9 = load i32, i32* %pow, align 4
  %add10 = add i32 %tmp_8, %tmp_9
  store i32 %add10, i32* %testResults, align 4
  %fact = alloca i32, align 4
  %call_factorial = call i32 @factorial(i32 5)
  store i32 %call_factorial, i32* %fact, align 4
  %tmp_11 = load i32, i32* %testResults, align 4
  %tmp_12 = load i32, i32* %fact, align 4
  %add13 = add i32 %tmp_11, %tmp_12
  store i32 %add13, i32* %testResults, align 4
  %tmp_14 = load i32, i32* %testResults, align 4
  ret i32 %tmp_14
  ret i32 0
}
