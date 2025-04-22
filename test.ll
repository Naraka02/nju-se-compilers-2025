; ModuleID = 'module'
source_filename = "module"

@globalVar = global i32 100
@GLOBAL_CONST = global i32 1024

define i32 @complexFunction(i32 %0, i32 %1) {
complexFunctionEntry:
  %param1 = alloca i32, align 4
  store i32 %0, i32* %param1, align 4
  %param2 = alloca i32, align 4
  store i32 %1, i32* %param2, align 4
  %localResult = alloca i32, align 4
  store i32 0, i32* %localResult, align 4
  %load = load i32, i32* %param1, align 4
  %load1 = load i32, i32* %param2, align 4
  %cmp = icmp sgt i32 %load, %load1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %complexFunctionEntry
  %load2 = load i32, i32* %param1, align 4
  %load3 = load i32, i32* %param2, align 4
  %sub = sub i32 %load2, %load3
  store i32 %sub, i32* %localResult, align 4
  br label %if.end

if.else:                                          ; preds = %complexFunctionEntry
  %load7 = load i32, i32* %param1, align 4
  %load8 = load i32, i32* %param2, align 4
  %cmp9 = icmp slt i32 %load7, %load8
  br i1 %cmp9, label %if.then4, label %if.else5

if.end:                                           ; preds = %if.end6, %if.then
  %load25 = load i32, i32* %localResult, align 4
  ret i32 %load25

if.then4:                                         ; preds = %if.else
  %load10 = load i32, i32* %param2, align 4
  %load11 = load i32, i32* %param1, align 4
  %sub12 = sub i32 %load10, %load11
  store i32 %sub12, i32* %localResult, align 4
  br label %while.cond

if.else5:                                         ; preds = %if.else
  %load22 = load i32, i32* %param1, align 4
  %load23 = load i32, i32* %param2, align 4
  %mul24 = mul i32 %load22, %load23
  store i32 %mul24, i32* %localResult, align 4
  br label %if.end6

if.end6:                                          ; preds = %if.else5, %while.end
  br label %if.end

while.cond:                                       ; preds = %if.end18, %if.then4
  %load13 = load i32, i32* %localResult, align 4
  %cmp14 = icmp slt i32 %load13, 1024
  br i1 %cmp14, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load15 = load i32, i32* %localResult, align 4
  %mul = mul i32 %load15, 2
  store i32 %mul, i32* %localResult, align 4
  %load19 = load i32, i32* %localResult, align 4
  %load20 = load i32, i32* @globalVar, align 4
  %cmp21 = icmp sgt i32 %load19, %load20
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
  %load = load i32, i32* %x, align 4
  %add = add i32 %load, 3
  store i32 %add, i32* %y, align 4
  %z = alloca i32, align 4
  %load1 = load i32, i32* %y, align 4
  %mul = mul i32 %load1, 2
  store i32 %mul, i32* %z, align 4
  %load2 = load i32, i32* %z, align 4
  %cmp = icmp sgt i32 %load2, 10
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %nestedBlocksEntry
  %load3 = load i32, i32* %z, align 4
  %sub = sub i32 %load3, 1
  store i32 %sub, i32* %z, align 4
  br label %if.end

if.else:                                          ; preds = %nestedBlocksEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret void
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

define i32 @mixedOperations(i32 %0, i32 %1) {
mixedOperationsEntry:
  %a = alloca i32, align 4
  store i32 %0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %1, i32* %b, align 4
  %temp = alloca i32, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* %b, align 4
  %add = add i32 %load, %load1
  %load2 = load i32, i32* %a, align 4
  %load3 = load i32, i32* %b, align 4
  %sub = sub i32 %load2, %load3
  %mul = mul i32 %add, %sub
  store i32 %mul, i32* %temp, align 4
  %load4 = load i32, i32* %temp, align 4
  %rem = srem i32 %load4, 1024
  store i32 %rem, i32* %temp, align 4
  %load5 = load i32, i32* %temp, align 4
  %load6 = load i32, i32* %b, align 4
  %add7 = add i32 %load6, 1
  %div = sdiv exact i32 %load5, %add7
  store i32 %div, i32* %temp, align 4
  %load8 = load i32, i32* %temp, align 4
  ret i32 %load8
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
  %load = load i32, i32* @globalVar, align 4
  %call_complexFunction = call i32 @complexFunction(i32 %load, i32 42)
  store i32 %call_complexFunction, i32* %result1, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end11, %if.then, %mainEntry
  %load1 = load i32, i32* %counter, align 4
  %cmp = icmp slt i32 %load1, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load2 = load i32, i32* %result2, align 4
  %load3 = load i32, i32* %result1, align 4
  %load4 = load i32, i32* %counter, align 4
  %call_mixedOperations = call i32 @mixedOperations(i32 %load3, i32 %load4)
  %add = add i32 %load2, %call_mixedOperations
  store i32 %add, i32* %result2, align 4
  %load5 = load i32, i32* %counter, align 4
  %add6 = add i32 %load5, 1
  store i32 %add6, i32* %counter, align 4
  %load7 = load i32, i32* %counter, align 4
  %cmp8 = icmp eq i32 %load7, 3
  br i1 %cmp8, label %if.then, label %if.else

while.end:                                        ; preds = %if.then9, %while.cond
  call void @nestedBlocks()
  %finalResult = alloca i32, align 4
  %load14 = load i32, i32* %result2, align 4
  %rem = srem i32 %load14, 6
  %call_factorial = call i32 @factorial(i32 %rem)
  store i32 %call_factorial, i32* %finalResult, align 4
  %load18 = load i32, i32* %finalResult, align 4
  %cmp19 = icmp sgt i32 %load18, 10
  br i1 %cmp19, label %land.lhs.true, label %lor.lhs.false

if.then:                                          ; preds = %while.body
  br label %while.cond
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load12 = load i32, i32* %result2, align 4
  %cmp13 = icmp sgt i32 %load12, 1000
  br i1 %cmp13, label %if.then9, label %if.else10

if.then9:                                         ; preds = %if.end
  br label %while.end
  br label %if.end11

if.else10:                                        ; preds = %if.end
  br label %if.end11

if.end11:                                         ; preds = %if.else10, %if.then9
  br label %while.cond

if.then15:                                        ; preds = %lor.lhs.false, %land.lhs.true
  %load24 = load i32, i32* %finalResult, align 4
  %load25 = load i32, i32* @globalVar, align 4
  %add26 = add i32 %load24, %load25
  store i32 %add26, i32* %finalResult, align 4
  br label %if.end17

if.else16:                                        ; preds = %lor.lhs.false
  %load27 = load i32, i32* %finalResult, align 4
  %sub = sub i32 %load27, 1024
  store i32 %sub, i32* %finalResult, align 4
  br label %if.end17

if.end17:                                         ; preds = %if.else16, %if.then15
  %load28 = load i32, i32* %finalResult, align 4
  ret i32 %load28

land.lhs.true:                                    ; preds = %while.end
  %load20 = load i32, i32* %result1, align 4
  %cmp21 = icmp slt i32 %load20, 200
  br i1 %cmp21, label %if.then15, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %while.end
  %load22 = load i32, i32* %result2, align 4
  %cmp23 = icmp eq i32 %load22, 0
  br i1 %cmp23, label %if.then15, label %if.else16
}
