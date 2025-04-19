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
  br label %whileCond

whileCond:                                        ; preds = %if.merge, %mainEntry
  %load = load i32, i32* %i, align 4
  br i32 10, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load1 = load i32, i32* %i, align 4
  %rem = srem i32 %load1, 2
  br i32 0, label %if.then, label %if.else

if.then:                                          ; preds = %whileBody
  %load2 = load i32, i32* @x, align 4
  %load3 = load i32, i32* %i, align 4
  %add = add nuw i32 %load2, %load3
  store i32 %add, i32* @x, align 4
  br label %if.merge

if.else:                                          ; preds = %whileBody
  %load4 = load i32, i32* @x, align 4
  %load5 = load i32, i32* %i, align 4
  %mul = mul nuw i32 %load4, %load5
  store i32 %mul, i32* @y, align 4
  br label %if.merge

if.merge:                                         ; preds = %if.else, %if.then
  %load6 = load i32, i32* %i, align 4
  %add7 = add nuw i32 %load6, 1
  store i32 %add7, i32* %i, align 4
  br label %whileCond

whileNext:                                        ; preds = %whileCond
  call void @do_nothing()
  %load8 = load i32, i32* %i, align 4
  %cond_ = icmp eq i32 %load8, 0
  ret i1 %cond_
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
  %load3 = load i32, i32* %result, align 4
  br i32 15, label %if.then, label %if.else

if.then:                                          ; preds = %testEntry
  %load4 = load i32, i32* %result, align 4
  %sub = sub nuw i32 %load4, 10
  store i32 %sub, i32* %result, align 4
  br label %if.merge8

if.else:                                          ; preds = %testEntry
  %load5 = load i32, i32* %result, align 4
  br i32 20, label %if.then6, label %if.merge

if.then6:                                         ; preds = %if.else
  %load7 = load i32, i32* %result, align 4
  %add = add nuw i32 %load7, 10
  store i32 %add, i32* %result, align 4
  br label %if.merge

if.merge:                                         ; preds = %if.then6, %if.else
  br label %if.merge8

if.merge8:                                        ; preds = %if.merge, %if.then
  ret void
}

define i32 @factorial(i32 %0) {
factorialEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %load = load i32, i32* %n, align 4
  br i32 1, label %if.then, label %if.else

if.then:                                          ; preds = %factorialEntry
  ret i32 1
  br label %if.merge

if.else:                                          ; preds = %factorialEntry
  %load1 = load i32, i32* %n, align 4
  %load2 = load i32, i32* %n, align 4
  %sub = sub nuw i32 %load2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul nuw i32 %load1, %call_factorial
  ret i32 %mul
  br label %if.merge

if.merge:                                         ; preds = %if.else, %if.then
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
  br label %whileCond

whileCond:                                        ; preds = %whileBody, %calculateEntry
  %load1 = load i32, i32* %count, align 4
  %load2 = load i32, i32* %max, align 4
  br i32 %load2, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load3 = load i32, i32* %count, align 4
  %add = add nuw i32 %load3, 1
  store i32 %add, i32* %count, align 4
  br label %whileCond

whileNext:                                        ; preds = %whileCond
  ret void
  ret void
}
