; ModuleID = 'module'
source_filename = "module"

define i32 @factorial(i32 %0) {
factorialEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %result = alloca i32, align 4
  store i32 1, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end, %factorialEntry
  %load = load i32, i32* %i, align 4
  %load1 = load i32, i32* %n, align 4
  %cmp = icmp sle i32 %load, %load1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load2 = load i32, i32* %result, align 4
  %load3 = load i32, i32* %i, align 4
  %mul = mul i32 %load2, %load3
  store i32 %mul, i32* %result, align 4
  %load4 = load i32, i32* %i, align 4
  %add = add i32 %load4, 1
  store i32 %add, i32* %i, align 4
  %load5 = load i32, i32* %i, align 4
  %cmp6 = icmp sgt i32 %load5, 10
  br i1 %cmp6, label %if.then, label %if.else

while.end:                                        ; preds = %if.then, %while.cond
  %load7 = load i32, i32* %result, align 4
  ret i32 %load7

if.then:                                          ; preds = %while.body
  br label %while.end
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond
}

define i32 @main() {
mainEntry:
  %limit = alloca i32, align 4
  store i32 5, i32* %limit, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %load = load i32, i32* %j, align 4
  %load1 = load i32, i32* %limit, align 4
  %cmp = icmp slt i32 %load, %load1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load2 = load i32, i32* %sum, align 4
  %load3 = load i32, i32* %j, align 4
  %call_factorial = call i32 @factorial(i32 %load3)
  %add = add i32 %load2, %call_factorial
  store i32 %add, i32* %sum, align 4
  %load4 = load i32, i32* %j, align 4
  %add5 = add i32 %load4, 1
  store i32 %add5, i32* %j, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %load6 = load i32, i32* %sum, align 4
  ret i32 %load6
}
