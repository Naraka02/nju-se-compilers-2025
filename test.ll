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
  %load26 = load i32, i32* %localResult, align 4
  ret i32 %load26

if.then4:                                         ; preds = %if.else
  %load10 = load i32, i32* %param2, align 4
  %load11 = load i32, i32* %param1, align 4
  %sub12 = sub i32 %load10, %load11
  store i32 %sub12, i32* %localResult, align 4
  br label %while.cond

if.else5:                                         ; preds = %if.else
  %load23 = load i32, i32* %param1, align 4
  %load24 = load i32, i32* %param2, align 4
  %mul25 = mul i32 %load23, %load24
  store i32 %mul25, i32* %localResult, align 4
  br label %if.end6

if.end6:                                          ; preds = %if.else5, %while.end
  br label %if.end

while.cond:                                       ; preds = %if.end19, %if.then4
  %load13 = load i32, i32* %localResult, align 4
  %load14 = load i32, i32* @GLOBAL_CONST, align 4
  %cmp15 = icmp slt i32 %load13, %load14
  br i1 %cmp15, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load16 = load i32, i32* %localResult, align 4
  %mul = mul i32 %load16, 2
  store i32 %mul, i32* %localResult, align 4
  %load20 = load i32, i32* %localResult, align 4
  %load21 = load i32, i32* @globalVar, align 4
  %cmp22 = icmp sgt i32 %load20, %load21
  br i1 %cmp22, label %if.then17, label %if.else18

while.end:                                        ; preds = %if.then17, %while.cond
  br label %if.end6

if.then17:                                        ; preds = %while.body
  br label %while.end
  br label %if.end19

if.else18:                                        ; preds = %while.body
  br label %if.end19

if.end19:                                         ; preds = %if.else18, %if.then17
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
  %load5 = load i32, i32* @GLOBAL_CONST, align 4
  %rem = srem i32 %load4, %load5
  store i32 %rem, i32* %temp, align 4
  %load6 = load i32, i32* %temp, align 4
  %load7 = load i32, i32* %b, align 4
  %add8 = add i32 %load7, 1
  %div = sdiv exact i32 %load6, %add8
  store i32 %div, i32* %temp, align 4
  %load9 = load i32, i32* %temp, align 4
  ret i32 %load9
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
  %load = load i32, i32* @globalVar, align 4
  %load1 = load i32, i32* %localConst, align 4
  %call_complexFunction = call i32 @complexFunction(i32 %load, i32 %load1)
  store i32 %call_complexFunction, i32* %result1, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end12, %if.then, %mainEntry
  %load2 = load i32, i32* %counter, align 4
  %cmp = icmp slt i32 %load2, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load3 = load i32, i32* %result2, align 4
  %load4 = load i32, i32* %result1, align 4
  %load5 = load i32, i32* %counter, align 4
  %call_mixedOperations = call i32 @mixedOperations(i32 %load4, i32 %load5)
  %add = add i32 %load3, %call_mixedOperations
  store i32 %add, i32* %result2, align 4
  %load6 = load i32, i32* %counter, align 4
  %add7 = add i32 %load6, 1
  store i32 %add7, i32* %counter, align 4
  %load8 = load i32, i32* %counter, align 4
  %cmp9 = icmp eq i32 %load8, 3
  br i1 %cmp9, label %if.then, label %if.else

while.end:                                        ; preds = %if.then10, %while.cond
  call void @nestedBlocks()
  %finalResult = alloca i32, align 4
  %load15 = load i32, i32* %result2, align 4
  %rem = srem i32 %load15, 6
  %call_factorial = call i32 @factorial(i32 %rem)
  store i32 %call_factorial, i32* %finalResult, align 4
  %load19 = load i32, i32* %finalResult, align 4
  %cmp20 = icmp sgt i32 %load19, 10
  br i1 %cmp20, label %land.lhs.true, label %lor.lhs.false

if.then:                                          ; preds = %while.body
  br label %while.cond
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load13 = load i32, i32* %result2, align 4
  %cmp14 = icmp sgt i32 %load13, 1000
  br i1 %cmp14, label %if.then10, label %if.else11

if.then10:                                        ; preds = %if.end
  br label %while.end
  br label %if.end12

if.else11:                                        ; preds = %if.end
  br label %if.end12

if.end12:                                         ; preds = %if.else11, %if.then10
  br label %while.cond

if.then16:                                        ; preds = %lor.lhs.false, %land.lhs.true
  %load25 = load i32, i32* %finalResult, align 4
  %load26 = load i32, i32* @globalVar, align 4
  %add27 = add i32 %load25, %load26
  store i32 %add27, i32* %finalResult, align 4
  br label %if.end18

if.else17:                                        ; preds = %lor.lhs.false
  %load28 = load i32, i32* %finalResult, align 4
  %load29 = load i32, i32* @GLOBAL_CONST, align 4
  %sub = sub i32 %load28, %load29
  store i32 %sub, i32* %finalResult, align 4
  br label %if.end18

if.end18:                                         ; preds = %if.else17, %if.then16
  %load30 = load i32, i32* %finalResult, align 4
  ret i32 %load30

land.lhs.true:                                    ; preds = %while.end
  %load21 = load i32, i32* %result1, align 4
  %cmp22 = icmp slt i32 %load21, 200
  br i1 %cmp22, label %if.then16, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %while.end
  %load23 = load i32, i32* %result2, align 4
  %cmp24 = icmp eq i32 %load23, 0
  br i1 %cmp24, label %if.then16, label %if.else17
}
