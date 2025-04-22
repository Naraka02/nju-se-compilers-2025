; ModuleID = 'module'
source_filename = "module"

define i32 @factorial(i32 %n) {
factorialEntry:
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  %result = alloca i32, align 4
  store i32 1, i32* %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %factorialEntry
  %tmp_ = load i32, i32* %n.addr, align 4
  %cmp = icmp sgt i32 %tmp_, 1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %result, align 4
  %tmp_2 = load i32, i32* %n.addr, align 4
  %mul = mul i32 %tmp_1, %tmp_2
  store i32 %mul, i32* %result, align 4
  %tmp_3 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %tmp_3, 1
  store i32 %sub, i32* %n.addr, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_4 = load i32, i32* %result, align 4
  ret i32 %tmp_4
}

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  %call_factorial = call i32 @factorial(i32 5)
  store i32 %call_factorial, i32* %x, align 4
  %tmp_ = load i32, i32* %x, align 4
  ret i32 %tmp_
  ret i32 0
}
