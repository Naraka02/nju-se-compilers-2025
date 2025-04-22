; ModuleID = 'module'
source_filename = "module"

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

define i32 @main() {
mainEntry:
  %call_factorial = call i32 @factorial(i32 5)
  ret i32 %call_factorial
  ret i32 0
}
