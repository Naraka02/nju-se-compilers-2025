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

if.then:                                          ; preds = %while.body
  %tmp_7 = load i32, i32* %result, align 4
  ret i32 0

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_8 = load i32, i32* %result, align 4
  ret i32 0
}

define i32 @factorial(i32 %n) {
factorialEntry:
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  %tmp_ = load i32, i32* %n.addr, align 4
  %cmp = icmp sle i32 %tmp_, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %factorialEntry
  ret i32 0

if.else:                                          ; preds = %factorialEntry
  br label %if.end

if.end:                                           ; preds = %if.else
  %tmp_1 = load i32, i32* %n.addr, align 4
  %tmp_2 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %tmp_2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul i32 %tmp_1, %call_factorial
  ret i32 0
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
  ret i32 0

if.else:                                          ; preds = %fibonacciEntry
  br label %if.end

if.end:                                           ; preds = %if.else
  %tmp_3 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %tmp_3, 1
  %call_fibonacci = call i32 @fibonacci(i32 %sub)
  %tmp_4 = load i32, i32* %n.addr, align 4
  %sub5 = sub i32 %tmp_4, 2
  %call_fibonacci6 = call i32 @fibonacci(i32 %sub5)
  %add7 = add i32 %call_fibonacci, %call_fibonacci6
  ret i32 0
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
  br label %if.end16

if.else:                                          ; preds = %complexCalculationEntry
  %tmp_5 = load i32, i32* %x.addr, align 4
  %tmp_6 = load i32, i32* %y.addr, align 4
  %cmp7 = icmp slt i32 %tmp_5, %tmp_6
  br i1 %cmp7, label %if.then8, label %if.else12

if.then8:                                         ; preds = %if.else
  %tmp_9 = load i32, i32* %y.addr, align 4
  %tmp_10 = load i32, i32* %x.addr, align 4
  %sub11 = sub i32 %tmp_9, %tmp_10
  %call_factorial = call i32 @factorial(i32 %sub11)
  store i32 %call_factorial, i32* %result, align 4
  br label %if.end

if.else12:                                        ; preds = %if.else
  %tmp_13 = load i32, i32* %x.addr, align 4
  %tmp_14 = load i32, i32* %y.addr, align 4
  %mul = mul i32 %tmp_13, %tmp_14
  %tmp_15 = load i32, i32* @BASE, align 4
  %add = add i32 %mul, %tmp_15
  store i32 %add, i32* %result, align 4
  br label %if.end

if.end:                                           ; preds = %if.else12, %if.then8
  br label %if.end16

if.end16:                                         ; preds = %if.end, %if.then
  br label %while.cond

while.cond:                                       ; preds = %if.end28, %if.end16
  %tmp_17 = load i32, i32* %result, align 4
  %tmp_18 = load i32, i32* @BASE, align 4
  %cmp19 = icmp sgt i32 %tmp_17, %tmp_18
  br i1 %cmp19, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_20 = load i32, i32* %result, align 4
  %tmp_21 = load i32, i32* @BASE, align 4
  %sub22 = sub i32 %tmp_20, %tmp_21
  store i32 %sub22, i32* %result, align 4
  %tmp_23 = load i32, i32* %result, align 4
  %tmp_24 = load i32, i32* @BASE, align 4
  %div = sdiv exact i32 %tmp_24, 2
  %cmp25 = icmp slt i32 %tmp_23, %div
  br i1 %cmp25, label %if.then26, label %if.else27

if.then26:                                        ; preds = %while.body
  br label %while.end

if.else27:                                        ; preds = %while.body
  br label %if.end28

if.end28:                                         ; preds = %if.else27
  br label %while.cond

while.end:                                        ; preds = %if.then26, %while.cond
  %tmp_29 = load i32, i32* %result, align 4
  ret i32 0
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
  %TEST_CASE = alloca i32, align 4
  store i32 5, i32* %TEST_CASE, align 4
  %testResults = alloca i32, align 4
  store i32 0, i32* %testResults, align 4
  %fib = alloca i32, align 4
  %tmp_ = load i32, i32* %TEST_CASE, align 4
  %call_fibonacci = call i32 @fibonacci(i32 %tmp_)
  store i32 %call_fibonacci, i32* %fib, align 4
  %tmp_1 = load i32, i32* %testResults, align 4
  %tmp_2 = load i32, i32* %fib, align 4
  %add = add i32 %tmp_1, %tmp_2
  store i32 %add, i32* %testResults, align 4
  %calc = alloca i32, align 4
  %call_complexCalculation = call i32 @complexCalculation(i32 3, i32 5)
  store i32 %call_complexCalculation, i32* %calc, align 4
  %tmp_3 = load i32, i32* %testResults, align 4
  %tmp_4 = load i32, i32* %calc, align 4
  %add5 = add i32 %tmp_3, %tmp_4
  store i32 %add5, i32* %testResults, align 4
  call void @nestedScopesTest()
  %tmp_6 = load i32, i32* %testResults, align 4
  %tmp_7 = load i32, i32* @globalCounter, align 4
  %add8 = add i32 %tmp_6, %tmp_7
  store i32 %add8, i32* %testResults, align 4
  %pow = alloca i32, align 4
  %call_power = call i32 @power(i32 2, i32 5)
  store i32 %call_power, i32* %pow, align 4
  %tmp_9 = load i32, i32* %testResults, align 4
  %tmp_10 = load i32, i32* %pow, align 4
  %add11 = add i32 %tmp_9, %tmp_10
  store i32 %add11, i32* %testResults, align 4
  %fact = alloca i32, align 4
  %tmp_12 = load i32, i32* %TEST_CASE, align 4
  %call_factorial = call i32 @factorial(i32 %tmp_12)
  store i32 %call_factorial, i32* %fact, align 4
  %tmp_13 = load i32, i32* %testResults, align 4
  %tmp_14 = load i32, i32* %fact, align 4
  %add15 = add i32 %tmp_13, %tmp_14
  store i32 %add15, i32* %testResults, align 4
  %tmp_16 = load i32, i32* %testResults, align 4
  ret i32 0
}
