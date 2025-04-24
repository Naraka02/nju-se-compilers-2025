; ModuleID = 'module'
source_filename = "module"

@globalVar = global i32 100
@GLOBAL_CONST = global i32 1024

define i32 @complexFunction(i32 %param1, i32 %param2) {
complexFunctionEntry:
  %param1.addr = alloca i32, align 4
  store i32 %param1, i32* %param1.addr, align 4
  %param2.addr = alloca i32, align 4
  store i32 %param2, i32* %param2.addr, align 4
  %localResult = alloca i32, align 4
  store i32 0, i32* %localResult, align 4
  %tmp_ = load i32, i32* %param1.addr, align 4
  %tmp_1 = load i32, i32* %param2.addr, align 4
  %cmp = icmp sgt i32 %tmp_, %tmp_1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %complexFunctionEntry
  %tmp_2 = load i32, i32* %param1.addr, align 4
  %tmp_3 = load i32, i32* %param2.addr, align 4
  %sub = sub i32 %tmp_2, %tmp_3
  store i32 %sub, i32* %localResult, align 4
  br label %if.end25

if.else:                                          ; preds = %complexFunctionEntry
  %tmp_4 = load i32, i32* %param1.addr, align 4
  %tmp_5 = load i32, i32* %param2.addr, align 4
  %cmp6 = icmp slt i32 %tmp_4, %tmp_5
  br i1 %cmp6, label %if.then7, label %if.else20

if.then7:                                         ; preds = %if.else
  %tmp_8 = load i32, i32* %param2.addr, align 4
  %tmp_9 = load i32, i32* %param1.addr, align 4
  %sub10 = sub i32 %tmp_8, %tmp_9
  store i32 %sub10, i32* %localResult, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end, %if.then7
  %tmp_11 = load i32, i32* %localResult, align 4
  %tmp_12 = load i32, i32* @GLOBAL_CONST, align 4
  %cmp13 = icmp slt i32 %tmp_11, %tmp_12
  br i1 %cmp13, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_14 = load i32, i32* %localResult, align 4
  %mul = mul i32 %tmp_14, 2
  store i32 %mul, i32* %localResult, align 4
  %tmp_15 = load i32, i32* %localResult, align 4
  %tmp_16 = load i32, i32* @globalVar, align 4
  %cmp17 = icmp sgt i32 %tmp_15, %tmp_16
  br i1 %cmp17, label %if.then18, label %if.else19

if.then18:                                        ; preds = %while.body
  br label %while.end

if.else19:                                        ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else19
  br label %while.cond

while.end:                                        ; preds = %if.then18, %while.cond
  br label %if.end24

if.else20:                                        ; preds = %if.else
  %tmp_21 = load i32, i32* %param1.addr, align 4
  %tmp_22 = load i32, i32* %param2.addr, align 4
  %mul23 = mul i32 %tmp_21, %tmp_22
  store i32 %mul23, i32* %localResult, align 4
  br label %if.end24

if.end24:                                         ; preds = %if.else20, %while.end
  br label %if.end25

if.end25:                                         ; preds = %if.end24, %if.then
  %tmp_26 = load i32, i32* %localResult, align 4
  ret i32 0
}

define void @nestedBlocks() {
nestedBlocksEntry:
  %x = alloca i32, align 4
  store i32 5, i32* %x, align 4
  %y = alloca i32, align 4
  %tmp_ = load i32, i32* %x, align 4
  %add = add i32 %tmp_, 3
  store i32 %add, i32* %y, align 4
  %z = alloca i32, align 4
  %tmp_1 = load i32, i32* %y, align 4
  %mul = mul i32 %tmp_1, 2
  store i32 %mul, i32* %z, align 4
  %tmp_2 = load i32, i32* %z, align 4
  %cmp = icmp sgt i32 %tmp_2, 10
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %nestedBlocksEntry
  %tmp_3 = load i32, i32* %z, align 4
  %sub = sub i32 %tmp_3, 1
  store i32 %sub, i32* %z, align 4
  br label %if.end

if.else:                                          ; preds = %nestedBlocksEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret void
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

define i32 @mixedOperations(i32 %a, i32 %b) {
mixedOperationsEntry:
  %a.addr = alloca i32, align 4
  store i32 %a, i32* %a.addr, align 4
  %b.addr = alloca i32, align 4
  store i32 %b, i32* %b.addr, align 4
  %temp = alloca i32, align 4
  %tmp_ = load i32, i32* %a.addr, align 4
  %tmp_1 = load i32, i32* %b.addr, align 4
  %add = add i32 %tmp_, %tmp_1
  %tmp_2 = load i32, i32* %a.addr, align 4
  %tmp_3 = load i32, i32* %b.addr, align 4
  %sub = sub i32 %tmp_2, %tmp_3
  %mul = mul i32 %add, %sub
  store i32 %mul, i32* %temp, align 4
  %tmp_4 = load i32, i32* %temp, align 4
  %tmp_5 = load i32, i32* @GLOBAL_CONST, align 4
  %rem = srem i32 %tmp_4, %tmp_5
  store i32 %rem, i32* %temp, align 4
  %tmp_6 = load i32, i32* %temp, align 4
  %tmp_7 = load i32, i32* %b.addr, align 4
  %add8 = add i32 %tmp_7, 1
  %div = sdiv exact i32 %tmp_6, %add8
  store i32 %div, i32* %temp, align 4
  %tmp_9 = load i32, i32* %temp, align 4
  ret i32 0
}

define i32 @main() {
mainEntry:
  %localConst = alloca i32, align 4
  store i32 42, i32* %localConst, align 4
  %result1 = alloca i32, align 4
  store i32 0, i32* %result1, align 4
  %result2 = alloca i32, align 4
  store i32 0, i32* %result2, align 4
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %tmp_ = load i32, i32* @globalVar, align 4
  %tmp_1 = load i32, i32* %localConst, align 4
  %call_complexFunction = call i32 @complexFunction(i32 %tmp_, i32 %tmp_1)
  store i32 %call_complexFunction, i32* %result1, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end14, %if.then, %mainEntry
  %tmp_2 = load i32, i32* %counter, align 4
  %cmp = icmp slt i32 %tmp_2, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_3 = load i32, i32* %result2, align 4
  %tmp_4 = load i32, i32* %result1, align 4
  %tmp_5 = load i32, i32* %counter, align 4
  %call_mixedOperations = call i32 @mixedOperations(i32 %tmp_4, i32 %tmp_5)
  %add = add i32 %tmp_3, %call_mixedOperations
  store i32 %add, i32* %result2, align 4
  %tmp_6 = load i32, i32* %counter, align 4
  %add7 = add i32 %tmp_6, 1
  store i32 %add7, i32* %counter, align 4
  %tmp_8 = load i32, i32* %counter, align 4
  %cmp9 = icmp eq i32 %tmp_8, 3
  br i1 %cmp9, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  br label %while.cond

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else
  %tmp_10 = load i32, i32* %result2, align 4
  %cmp11 = icmp sgt i32 %tmp_10, 1000
  br i1 %cmp11, label %if.then12, label %if.else13

if.then12:                                        ; preds = %if.end
  br label %while.end

if.else13:                                        ; preds = %if.end
  br label %if.end14

if.end14:                                         ; preds = %if.else13
  br label %while.cond

while.end:                                        ; preds = %if.then12, %while.cond
  call void @nestedBlocks()
  %finalResult = alloca i32, align 4
  %tmp_15 = load i32, i32* %result2, align 4
  %rem = srem i32 %tmp_15, 6
  %call_factorial = call i32 @factorial(i32 %rem)
  store i32 %call_factorial, i32* %finalResult, align 4
  %tmp_16 = load i32, i32* %finalResult, align 4
  %cmp17 = icmp sgt i32 %tmp_16, 10
  br i1 %cmp17, label %land.lhs.true, label %lor.lhs.false

land.lhs.true:                                    ; preds = %while.end
  %tmp_18 = load i32, i32* %result1, align 4
  %cmp19 = icmp slt i32 %tmp_18, 200
  br i1 %cmp19, label %if.then22, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %while.end
  %tmp_20 = load i32, i32* %result2, align 4
  %cmp21 = icmp eq i32 %tmp_20, 0
  br i1 %cmp21, label %if.then22, label %if.else26

if.then22:                                        ; preds = %lor.lhs.false, %land.lhs.true
  %tmp_23 = load i32, i32* %finalResult, align 4
  %tmp_24 = load i32, i32* @globalVar, align 4
  %add25 = add i32 %tmp_23, %tmp_24
  store i32 %add25, i32* %finalResult, align 4
  br label %if.end29

if.else26:                                        ; preds = %lor.lhs.false
  %tmp_27 = load i32, i32* %finalResult, align 4
  %tmp_28 = load i32, i32* @GLOBAL_CONST, align 4
  %sub = sub i32 %tmp_27, %tmp_28
  store i32 %sub, i32* %finalResult, align 4
  br label %if.end29

if.end29:                                         ; preds = %if.else26, %if.then22
  %tmp_30 = load i32, i32* %finalResult, align 4
  ret i32 0
}
