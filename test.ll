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
  br label %whileCond

whileCond:                                        ; preds = %if.merge, %powerEntry
  %load = load i32, i32* %i, align 4
  %load1 = load i32, i32* %exponent, align 4
  br i32 %load1, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load2 = load i32, i32* %result, align 4
  %load3 = load i32, i32* %base, align 4
  %mul = mul nuw i32 %load2, %load3
  store i32 %mul, i32* %result, align 4
  %load4 = load i32, i32* %i, align 4
  %add = add nuw i32 %load4, 1
  store i32 %add, i32* %i, align 4
  %load5 = load i32, i32* %result, align 4
  br i32 1000, label %if.then, label %if.merge

if.then:                                          ; preds = %whileBody
  %load6 = load i32, i32* %result, align 4
  ret i32 %load6
  br label %if.merge

if.merge:                                         ; preds = %if.then, %whileBody
  br label %whileCond

whileNext:                                        ; preds = %whileCond
  %load7 = load i32, i32* %result, align 4
  ret i32 %load7
}

define i32 @factorial(i32 %0) {
factorialEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %load = load i32, i32* %n, align 4
  br i32 1, label %if.then, label %if.merge

if.then:                                          ; preds = %factorialEntry
  ret i32 1
  br label %if.merge

if.merge:                                         ; preds = %if.then, %factorialEntry
  %load1 = load i32, i32* %n, align 4
  %load2 = load i32, i32* %n, align 4
  %sub = sub nuw i32 %load2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul nuw i32 %load1, %call_factorial
  ret i32 %mul
}

define i32 @fibonacci(i32 %0) {
fibonacciEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %load = load i32, i32* @globalCounter, align 4
  %add = add nuw i32 %load, 1
  store i32 %add, i32* @globalCounter, align 4
  %load1 = load i32, i32* %n, align 4
  br i32 1, label %if.then, label %if.merge

if.then:                                          ; preds = %fibonacciEntry
  %load2 = load i32, i32* %n, align 4
  ret i32 %load2
  br label %if.merge

if.merge:                                         ; preds = %if.then, %fibonacciEntry
  %load3 = load i32, i32* %n, align 4
  %sub = sub nuw i32 %load3, 1
  %call_fibonacci = call i32 @fibonacci(i32 %sub)
  %load4 = load i32, i32* %n, align 4
  %sub5 = sub nuw i32 %load4, 2
  %call_fibonacci6 = call i32 @fibonacci(i32 %sub5)
  %add7 = add nuw i32 %call_fibonacci, %call_fibonacci6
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
  br i32 %load1, label %if.then, label %if.else

if.then:                                          ; preds = %complexCalculationEntry
  %load2 = load i32, i32* %x, align 4
  %call_power = call i32 @power(i32 %load2, i32 2)
  %load3 = load i32, i32* %y, align 4
  %call_power4 = call i32 @power(i32 %load3, i32 2)
  %sub = sub nuw i32 %call_power, %call_power4
  store i32 %sub, i32* %result, align 4
  br label %if.merge15

if.else:                                          ; preds = %complexCalculationEntry
  %load5 = load i32, i32* %x, align 4
  %load6 = load i32, i32* %y, align 4
  br i32 %load6, label %if.then7, label %if.else11

if.then7:                                         ; preds = %if.else
  %load8 = load i32, i32* %y, align 4
  %load9 = load i32, i32* %x, align 4
  %sub10 = sub nuw i32 %load8, %load9
  %call_factorial = call i32 @factorial(i32 %sub10)
  store i32 %call_factorial, i32* %result, align 4
  br label %if.merge

if.else11:                                        ; preds = %if.else
  %load12 = load i32, i32* %x, align 4
  %load13 = load i32, i32* %y, align 4
  %mul = mul nuw i32 %load12, %load13
  %load14 = load i32, i32* @BASE, align 4
  %add = add nuw i32 %mul, %load14
  store i32 %add, i32* %result, align 4
  br label %if.merge

if.merge:                                         ; preds = %if.else11, %if.then7
  br label %if.merge15

if.merge15:                                       ; preds = %if.merge, %if.then
  br label %whileCond

whileCond:                                        ; preds = %if.merge24, %if.merge15
  %load16 = load i32, i32* %result, align 4
  %load17 = load i32, i32* @BASE, align 4
  br i32 %load17, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load18 = load i32, i32* %result, align 4
  %load19 = load i32, i32* @BASE, align 4
  %sub20 = sub nuw i32 %load18, %load19
  store i32 %sub20, i32* %result, align 4
  %load21 = load i32, i32* %result, align 4
  %load22 = load i32, i32* @BASE, align 4
  %div = sdiv exact i32 %load22, 2
  br i32 %div, label %if.then23, label %if.merge24

if.then23:                                        ; preds = %whileBody
  br label %whileNext

if.merge24:                                       ; preds = %unreachable, %whileBody
  br label %whileCond

whileNext:                                        ; preds = %if.then23, %whileCond
  %load25 = load i32, i32* %result, align 4
  ret i32 %load25
}

define void @nestedScopesTest() {
nestedScopesTestEntry:
  %a = alloca i32, align 4
  store i32 5, i32* %a, align 4
  %b = alloca i32, align 4
  %load = load i32, i32* %a, align 4
  %add = add nuw i32 %load, 3
  store i32 %add, i32* %b, align 4
  %a1 = alloca i32, align 4
  %load2 = load i32, i32* %b, align 4
  %mul = mul nuw i32 %load2, 2
  store i32 %mul, i32* %a1, align 4
  %load3 = load i32, i32* %a1, align 4
  %load4 = load i32, i32* %b, align 4
  br i32 %load4, label %if.then, label %if.else

if.then:                                          ; preds = %nestedScopesTestEntry
  %load5 = load i32, i32* %a1, align 4
  %load6 = load i32, i32* %b, align 4
  %sub = sub nuw i32 %load5, %load6
  store i32 %sub, i32* %b, align 4
  br label %if.merge

if.else:                                          ; preds = %nestedScopesTestEntry
  %load7 = load i32, i32* %b, align 4
  %load8 = load i32, i32* %a1, align 4
  %sub9 = sub nuw i32 %load7, %load8
  store i32 %sub9, i32* %b, align 4
  br label %if.merge

if.merge:                                         ; preds = %if.else, %if.then
  %load10 = load i32, i32* %b, align 4
  %add11 = add nuw i32 %load10, 1
  store i32 %add11, i32* %a, align 4
  %load12 = load i32, i32* @globalCounter, align 4
  %load13 = load i32, i32* %a, align 4
  %add14 = add nuw i32 %load12, %load13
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
  %add = add nuw i32 %load1, %load2
  store i32 %add, i32* %testResults, align 4
  %calc = alloca i32, align 4
  %call_complexCalculation = call i32 @complexCalculation(i32 3, i32 5)
  store i32 %call_complexCalculation, i32* %calc, align 4
  %load3 = load i32, i32* %testResults, align 4
  %load4 = load i32, i32* %calc, align 4
  %add5 = add nuw i32 %load3, %load4
  store i32 %add5, i32* %testResults, align 4
  call void @nestedScopesTest()
  %load6 = load i32, i32* %testResults, align 4
  %load7 = load i32, i32* @globalCounter, align 4
  %add8 = add nuw i32 %load6, %load7
  store i32 %add8, i32* %testResults, align 4
  %pow = alloca i32, align 4
  %call_power = call i32 @power(i32 2, i32 5)
  store i32 %call_power, i32* %pow, align 4
  %load9 = load i32, i32* %testResults, align 4
  %load10 = load i32, i32* %pow, align 4
  %add11 = add nuw i32 %load9, %load10
  store i32 %add11, i32* %testResults, align 4
  %fact = alloca i32, align 4
  %load12 = load i32, i32* %TEST_CASE, align 4
  %call_factorial = call i32 @factorial(i32 %load12)
  store i32 %call_factorial, i32* %fact, align 4
  %load13 = load i32, i32* %testResults, align 4
  %load14 = load i32, i32* %fact, align 4
  %add15 = add nuw i32 %load13, %load14
  store i32 %add15, i32* %testResults, align 4
  %load16 = load i32, i32* %testResults, align 4
  ret i32 %load16
}
