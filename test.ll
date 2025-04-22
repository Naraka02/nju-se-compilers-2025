; ModuleID = 'module'
source_filename = "module"

@BASE = global i32 10
@globalCounter = global i32 0

define i32 @power(i32 %0, i32 %1) {
powerEntry:
  %base = alloca i32, align 4
  store i32 %0, i32* %base, align 4
  %exponent = alloca i32, align 4
  store i32 %1, i32* %exponent, align 4
  %result = alloca i32, align 4
  store i32 1, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end, %powerEntry
  %load = load i32, i32* %i, align 4
  %load1 = load i32, i32* %exponent, align 4
  %cmp = icmp slt i32 %load, %load1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load2 = load i32, i32* %result, align 4
  %load3 = load i32, i32* %base, align 4
  %mul = mul i32 %load2, %load3
  store i32 %mul, i32* %result, align 4
  %load4 = load i32, i32* %i, align 4
  %add = add i32 %load4, 1
  store i32 %add, i32* %i, align 4
  %load5 = load i32, i32* %result, align 4
  %cmp6 = icmp sgt i32 %load5, 1000
  br i1 %cmp6, label %if.then, label %if.else

while.end:                                        ; preds = %while.cond
  %load8 = load i32, i32* %result, align 4
  ret i32 %load8

if.then:                                          ; preds = %while.body
  %load7 = load i32, i32* %result, align 4
  ret i32 %load7
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond
}

define i32 @factorial(i32 %0) {
factorialEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %load = load i32, i32* %n, align 4
  %cmp = icmp sle i32 %load, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %factorialEntry
  ret i32 1
  br label %if.end

if.else:                                          ; preds = %factorialEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load1 = load i32, i32* %n, align 4
  %load2 = load i32, i32* %n, align 4
  %sub = sub i32 %load2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul i32 %load1, %call_factorial
  ret i32 %mul
}

define i32 @fibonacci(i32 %0) {
fibonacciEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %load = load i32, i32* @globalCounter, align 4
  %add = add i32 %load, 1
  store i32 %add, i32* @globalCounter, align 4
  %load1 = load i32, i32* %n, align 4
  %cmp = icmp sle i32 %load1, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %fibonacciEntry
  %load2 = load i32, i32* %n, align 4
  ret i32 %load2
  br label %if.end

if.else:                                          ; preds = %fibonacciEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load3 = load i32, i32* %n, align 4
  %sub = sub i32 %load3, 1
  %call_fibonacci = call i32 @fibonacci(i32 %sub)
  %load4 = load i32, i32* %n, align 4
  %sub5 = sub i32 %load4, 2
  %call_fibonacci6 = call i32 @fibonacci(i32 %sub5)
  %add7 = add i32 %call_fibonacci, %call_fibonacci6
  ret i32 %add7
}

define i32 @complexCalculation(i32 %0, i32 %1) {
complexCalculationEntry:
  %x = alloca i32, align 4
  store i32 %0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 %1, i32* %y, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %load = load i32, i32* %x, align 4
  %load1 = load i32, i32* %y, align 4
  %cmp = icmp sgt i32 %load, %load1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %complexCalculationEntry
  %load2 = load i32, i32* %x, align 4
  %call_power = call i32 @power(i32 %load2, i32 2)
  %load3 = load i32, i32* %y, align 4
  %call_power4 = call i32 @power(i32 %load3, i32 2)
  %sub = sub i32 %call_power, %call_power4
  store i32 %sub, i32* %result, align 4
  br label %if.end

if.else:                                          ; preds = %complexCalculationEntry
  %load8 = load i32, i32* %x, align 4
  %load9 = load i32, i32* %y, align 4
  %cmp10 = icmp slt i32 %load8, %load9
  br i1 %cmp10, label %if.then5, label %if.else6

if.end:                                           ; preds = %if.end7, %if.then
  br label %while.cond

if.then5:                                         ; preds = %if.else
  %load11 = load i32, i32* %y, align 4
  %load12 = load i32, i32* %x, align 4
  %sub13 = sub i32 %load11, %load12
  %call_factorial = call i32 @factorial(i32 %sub13)
  store i32 %call_factorial, i32* %result, align 4
  br label %if.end7

if.else6:                                         ; preds = %if.else
  %load14 = load i32, i32* %x, align 4
  %load15 = load i32, i32* %y, align 4
  %mul = mul i32 %load14, %load15
  %load16 = load i32, i32* @BASE, align 4
  %add = add i32 %mul, %load16
  store i32 %add, i32* %result, align 4
  br label %if.end7

if.end7:                                          ; preds = %if.else6, %if.then5
  br label %if.end

while.cond:                                       ; preds = %if.end25, %if.end
  %load17 = load i32, i32* %result, align 4
  %load18 = load i32, i32* @BASE, align 4
  %cmp19 = icmp sgt i32 %load17, %load18
  br i1 %cmp19, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load20 = load i32, i32* %result, align 4
  %load21 = load i32, i32* @BASE, align 4
  %sub22 = sub i32 %load20, %load21
  store i32 %sub22, i32* %result, align 4
  %load26 = load i32, i32* %result, align 4
  %load27 = load i32, i32* @BASE, align 4
  %div = sdiv exact i32 %load27, 2
  %cmp28 = icmp slt i32 %load26, %div
  br i1 %cmp28, label %if.then23, label %if.else24

while.end:                                        ; preds = %if.then23, %while.cond
  %load29 = load i32, i32* %result, align 4
  ret i32 %load29

if.then23:                                        ; preds = %while.body
  br label %while.end
  br label %if.end25

if.else24:                                        ; preds = %while.body
  br label %if.end25

if.end25:                                         ; preds = %if.else24, %if.then23
  br label %while.cond
}

define void @nestedScopesTest() {
nestedScopesTestEntry:
  %a = alloca i32, align 4
  store i32 5, i32* %a, align 4
  %b = alloca i32, align 4
  %load = load i32, i32* %a, align 4
  %add = add i32 %load, 3
  store i32 %add, i32* %b, align 4
  %a1 = alloca i32, align 4
  %load2 = load i32, i32* %b, align 4
  %mul = mul i32 %load2, 2
  store i32 %mul, i32* %a1, align 4
  %load3 = load i32, i32* %a1, align 4
  %load4 = load i32, i32* %b, align 4
  %cmp = icmp sgt i32 %load3, %load4
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %nestedScopesTestEntry
  %load5 = load i32, i32* %a1, align 4
  %load6 = load i32, i32* %b, align 4
  %sub = sub i32 %load5, %load6
  store i32 %sub, i32* %b, align 4
  br label %if.end

if.else:                                          ; preds = %nestedScopesTestEntry
  %load7 = load i32, i32* %b, align 4
  %load8 = load i32, i32* %a1, align 4
  %sub9 = sub i32 %load7, %load8
  store i32 %sub9, i32* %b, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load10 = load i32, i32* %b, align 4
  %add11 = add i32 %load10, 1
  store i32 %add11, i32* %a, align 4
  %load12 = load i32, i32* @globalCounter, align 4
  %load13 = load i32, i32* %a, align 4
  %add14 = add i32 %load12, %load13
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
  %load = load i32, i32* %TEST_CASE, align 4
  %call_fibonacci = call i32 @fibonacci(i32 %load)
  store i32 %call_fibonacci, i32* %fib, align 4
  %load1 = load i32, i32* %testResults, align 4
  %load2 = load i32, i32* %fib, align 4
  %add = add i32 %load1, %load2
  store i32 %add, i32* %testResults, align 4
  %calc = alloca i32, align 4
  %call_complexCalculation = call i32 @complexCalculation(i32 3, i32 5)
  store i32 %call_complexCalculation, i32* %calc, align 4
  %load3 = load i32, i32* %testResults, align 4
  %load4 = load i32, i32* %calc, align 4
  %add5 = add i32 %load3, %load4
  store i32 %add5, i32* %testResults, align 4
  call void @nestedScopesTest()
  %load6 = load i32, i32* %testResults, align 4
  %load7 = load i32, i32* @globalCounter, align 4
  %add8 = add i32 %load6, %load7
  store i32 %add8, i32* %testResults, align 4
  %pow = alloca i32, align 4
  %call_power = call i32 @power(i32 2, i32 5)
  store i32 %call_power, i32* %pow, align 4
  %load9 = load i32, i32* %testResults, align 4
  %load10 = load i32, i32* %pow, align 4
  %add11 = add i32 %load9, %load10
  store i32 %add11, i32* %testResults, align 4
  %fact = alloca i32, align 4
  %load12 = load i32, i32* %TEST_CASE, align 4
  %call_factorial = call i32 @factorial(i32 %load12)
  store i32 %call_factorial, i32* %fact, align 4
  %load13 = load i32, i32* %testResults, align 4
  %load14 = load i32, i32* %fact, align 4
  %add15 = add i32 %load13, %load14
  store i32 %add15, i32* %testResults, align 4
  %load16 = load i32, i32* %testResults, align 4
  ret i32 %load16
}
