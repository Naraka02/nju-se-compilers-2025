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
  %load = load i32, i32* %i, align 4
  %cond_ = icmp slt i32 %load, 10
  br i1 %cond_, label %while.body, label %while.end
  br label %while.cond

while.cond:                                       ; preds = %if.end, %mainEntry

while.body:                                       ; preds = %mainEntry
  %load1 = load i32, i32* %i, align 4
  %rem = srem i32 %load1, 2
  %cond_2 = icmp eq i32 %rem, 0
  br i1 %cond_2, label %if.then, label %if.else

while.end:                                        ; preds = %mainEntry
  call void @do_nothing()
  %load9 = load i32, i32* %i, align 4
  %cond_10 = icmp eq i32 %load9, 0
  ret i1 %cond_10

if.then:                                          ; preds = %while.body
  %load3 = load i32, i32* @x, align 4
  %load4 = load i32, i32* %i, align 4
  %add = add nuw i32 %load3, %load4
  store i32 %add, i32* @x, align 4
  br label %if.end

if.else:                                          ; preds = %while.body
  %load5 = load i32, i32* @x, align 4
  %load6 = load i32, i32* %i, align 4
  %mul = mul nuw i32 %load5, %load6
  store i32 %mul, i32* @y, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load7 = load i32, i32* %i, align 4
  %add8 = add nuw i32 %load7, 1
  store i32 %add8, i32* %i, align 4
  br label %while.cond
}

define i32 @sum(i32 %0, i32 %1) {
sumEntry:
  %x = alloca i32, align 4
  store i32 %0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 %1, i32* %y, align 4
  store i32 10, i32* %x, align 4
  store i32 20, i32* %y, align 4
  %load = load i32, i32* %x, align 4
  %load1 = load i32, i32* %y, align 4
  %add = add nuw i32 %load, %load1
  ret i32 %add
}

define void @test() {
testEntry:
  %result = alloca i32, align 4
  %load = load i32, i32* @a, align 4
  %load1 = load i32, i32* @b, align 4
  %call_sum = call i32 @sum(i32 %load, i32 %load1)
  store i32 %call_sum, i32* %result, align 4
  %load2 = load i32, i32* %result, align 4
  %cond_ = icmp sgt i32 %load2, 10
  br i1 %cond_, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %testEntry
  %load3 = load i32, i32* %result, align 4
  %cond_4 = icmp slt i32 %load3, 15
  br i1 %cond_4, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  %load5 = load i32, i32* %result, align 4
  %sub = sub nuw i32 %load5, 10
  store i32 %sub, i32* %result, align 4
  br label %if.end

if.else:                                          ; preds = %land.lhs.true, %testEntry
  %load6 = load i32, i32* %result, align 4
  %cond_7 = icmp slt i32 %load6, 20
  br i1 %cond_7, label %if.then8, label %if.else9

if.end:                                           ; preds = %if.end10, %if.then
  ret void

if.then8:                                         ; preds = %if.else
  %load11 = load i32, i32* %result, align 4
  %add = add nuw i32 %load11, 10
  store i32 %add, i32* %result, align 4
  br label %if.end10

if.else9:                                         ; preds = %if.else
  br label %if.end10

if.end10:                                         ; preds = %if.else9, %if.then8
  br label %if.end
}

define i32 @factorial(i32 %0) {
factorialEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %load = load i32, i32* %n, align 4
  %cond_ = icmp sle i32 %load, 1
  br i1 %cond_, label %if.then, label %if.else

if.then:                                          ; preds = %factorialEntry
  ret i32 1
  br label %if.end

if.else:                                          ; preds = %factorialEntry
  %load1 = load i32, i32* %n, align 4
  %load2 = load i32, i32* %n, align 4
  %sub = sub nuw i32 %load2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul nuw i32 %load1, %call_factorial
  ret i32 %mul
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
}

define void @calculate() {
calculateEntry:
  %num = alloca i32, align 4
  store i32 5, i32* %num, align 4
  %fact = alloca i32, align 4
  %load = load i32, i32* %num, align 4
  %call_factorial = call i32 @factorial(i32 %load)
  store i32 %call_factorial, i32* %fact, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  %max = alloca i32, align 4
  store i32 10, i32* %max, align 4
  %load1 = load i32, i32* %count, align 4
  %load2 = load i32, i32* %max, align 4
  %cond_ = icmp slt i32 %load1, %load2
  br i1 %cond_, label %while.body, label %while.end
  br label %while.cond

while.cond:                                       ; preds = %while.body, %calculateEntry

while.body:                                       ; preds = %calculateEntry
  %load3 = load i32, i32* %count, align 4
  %add = add nuw i32 %load3, 1
  store i32 %add, i32* %count, align 4
  br label %while.cond

while.end:                                        ; preds = %calculateEntry
  ret void
  ret void
}
