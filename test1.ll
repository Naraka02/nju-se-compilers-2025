; ModuleID = 'module'
source_filename = "module"

define i32 @factorial(i32 %n) {
factorialEntry:
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  %result = alloca i32, align 4
  store i32 1, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end, %factorialEntry
  %tmp_ = load i32, i32* %i, align 4
  %tmp_1 = load i32, i32* %n.addr, align 4
  %cmp = icmp sle i32 %tmp_, %tmp_1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_2 = load i32, i32* %result, align 4
  %tmp_3 = load i32, i32* %i, align 4
  %mul = mul i32 %tmp_2, %tmp_3
  store i32 %mul, i32* %result, align 4
  %tmp_4 = load i32, i32* %i, align 4
  %add = add i32 %tmp_4, 1
  store i32 %add, i32* %i, align 4
  %tmp_5 = load i32, i32* %i, align 4
  %cmp6 = icmp sgt i32 %tmp_5, 10
  br i1 %cmp6, label %if.then, label %if.else

while.end:                                        ; preds = %if.then, %while.cond
  %tmp_7 = load i32, i32* %result, align 4
  ret i32 %tmp_7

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
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_ = load i32, i32* %j, align 4
  %cmp = icmp slt i32 %tmp_, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %sum, align 4
  %tmp_2 = load i32, i32* %j, align 4
  %call_factorial = call i32 @factorial(i32 %tmp_2)
  %add = add i32 %tmp_1, %call_factorial
  store i32 %add, i32* %sum, align 4
  %tmp_3 = load i32, i32* %j, align 4
  %add4 = add i32 %tmp_3, 1
  store i32 %add4, i32* %j, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_5 = load i32, i32* %sum, align 4
  ret i32 %tmp_5
}
