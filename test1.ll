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
  br label %if.end

if.else:                                          ; preds = %complexFunctionEntry
  %tmp_7 = load i32, i32* %param1.addr, align 4
  %tmp_8 = load i32, i32* %param2.addr, align 4
  %cmp9 = icmp slt i32 %tmp_7, %tmp_8
  br i1 %cmp9, label %if.then4, label %if.else5

if.end:                                           ; preds = %if.end6, %if.then
  %tmp_25 = load i32, i32* %localResult, align 4
  ret i32 %tmp_25

if.then4:                                         ; preds = %if.else
  %tmp_10 = load i32, i32* %param2.addr, align 4
  %tmp_11 = load i32, i32* %param1.addr, align 4
  %sub12 = sub i32 %tmp_10, %tmp_11
  store i32 %sub12, i32* %localResult, align 4
  br label %while.cond

if.else5:                                         ; preds = %if.else
  %tmp_22 = load i32, i32* %param1.addr, align 4
  %tmp_23 = load i32, i32* %param2.addr, align 4
  %mul24 = mul i32 %tmp_22, %tmp_23
  store i32 %mul24, i32* %localResult, align 4
  br label %if.end6

if.end6:                                          ; preds = %if.else5, %while.end
  br label %if.end

while.cond:                                       ; preds = %if.end18, %if.then4
  %tmp_13 = load i32, i32* %localResult, align 4
  %cmp14 = icmp slt i32 %tmp_13, 1024
  br i1 %cmp14, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_15 = load i32, i32* %localResult, align 4
  %mul = mul i32 %tmp_15, 2
  store i32 %mul, i32* %localResult, align 4
  %tmp_19 = load i32, i32* %localResult, align 4
  %tmp_20 = load i32, i32* @globalVar, align 4
  %cmp21 = icmp sgt i32 %tmp_19, %tmp_20
  br i1 %cmp21, label %if.then16, label %if.else17

while.end:                                        ; preds = %if.then16, %while.cond
  br label %if.end6

if.then16:                                        ; preds = %while.body
  br label %while.end
  br label %if.end18

if.else17:                                        ; preds = %while.body
  br label %if.end18

if.end18:                                         ; preds = %if.else17, %if.then16
  br label %while.cond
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
  %rem = srem i32 %tmp_4, 1024
  store i32 %rem, i32* %temp, align 4
  %tmp_5 = load i32, i32* %temp, align 4
  %tmp_6 = load i32, i32* %b.addr, align 4
  %add7 = add i32 %tmp_6, 1
  %div = sdiv exact i32 %tmp_5, %add7
  store i32 %div, i32* %temp, align 4
  %tmp_8 = load i32, i32* %temp, align 4
  ret i32 %tmp_8
  ret i32 0
}

define i32 @main() {
mainEntry:
  %result1 = alloca i32, align 4
  store i32 0, i32* %result1, align 4
  %result2 = alloca i32, align 4
  store i32 0, i32* %result2, align 4
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %tmp_ = load i32, i32* @globalVar, align 4
  %call_complexFunction = call i32 @complexFunction(i32 %tmp_, i32 42)
  store i32 %call_complexFunction, i32* %result1, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end11, %if.then, %mainEntry
  %tmp_1 = load i32, i32* %counter, align 4
  %cmp = icmp slt i32 %tmp_1, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_2 = load i32, i32* %result2, align 4
  %tmp_3 = load i32, i32* %result1, align 4
  %tmp_4 = load i32, i32* %counter, align 4
  %call_mixedOperations = call i32 @mixedOperations(i32 %tmp_3, i32 %tmp_4)
  %add = add i32 %tmp_2, %call_mixedOperations
  store i32 %add, i32* %result2, align 4
  %tmp_5 = load i32, i32* %counter, align 4
  %add6 = add i32 %tmp_5, 1
  store i32 %add6, i32* %counter, align 4
  %tmp_7 = load i32, i32* %counter, align 4
  %cmp8 = icmp eq i32 %tmp_7, 3
  br i1 %cmp8, label %if.then, label %if.else

while.end:                                        ; preds = %if.then9, %while.cond
  call void @nestedBlocks()
  %finalResult = alloca i32, align 4
  %tmp_14 = load i32, i32* %result2, align 4
  %rem = srem i32 %tmp_14, 6
  %call_factorial = call i32 @factorial(i32 %rem)
  store i32 %call_factorial, i32* %finalResult, align 4
  %tmp_18 = load i32, i32* %finalResult, align 4
  %cmp19 = icmp sgt i32 %tmp_18, 10
  br i1 %cmp19, label %land.lhs.true, label %lor.lhs.false

if.then:                                          ; preds = %while.body
  br label %while.cond
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_12 = load i32, i32* %result2, align 4
  %cmp13 = icmp sgt i32 %tmp_12, 1000
  br i1 %cmp13, label %if.then9, label %if.else10

if.then9:                                         ; preds = %if.end
  br label %while.end
  br label %if.end11

if.else10:                                        ; preds = %if.end
  br label %if.end11

if.end11:                                         ; preds = %if.else10, %if.then9
  br label %while.cond

if.then15:                                        ; preds = %lor.lhs.false, %land.lhs.true
  %tmp_24 = load i32, i32* %finalResult, align 4
  %tmp_25 = load i32, i32* @globalVar, align 4
  %add26 = add i32 %tmp_24, %tmp_25
  store i32 %add26, i32* %finalResult, align 4
  br label %if.end17

if.else16:                                        ; preds = %lor.lhs.false
  %tmp_27 = load i32, i32* %finalResult, align 4
  %sub = sub i32 %tmp_27, 1024
  store i32 %sub, i32* %finalResult, align 4
  br label %if.end17

if.end17:                                         ; preds = %if.else16, %if.then15
  %tmp_28 = load i32, i32* %finalResult, align 4
  ret i32 %tmp_28

land.lhs.true:                                    ; preds = %while.end
  %tmp_20 = load i32, i32* %result1, align 4
  %cmp21 = icmp slt i32 %tmp_20, 200
  br i1 %cmp21, label %if.then15, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %while.end
  %tmp_22 = load i32, i32* %result2, align 4
  %cmp23 = icmp eq i32 %tmp_22, 0
  br i1 %cmp23, label %if.then15, label %if.else16
}
