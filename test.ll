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
  br i32 %load1, label %if.then, label %if.else

if.then:                                          ; preds = %complexFunctionEntry
  %load2 = load i32, i32* %param1, align 4
  %load3 = load i32, i32* %param2, align 4
  %sub = sub nuw i32 %load2, %load3
  store i32 %sub, i32* %localResult, align 4
  br label %if.merge21

if.else:                                          ; preds = %complexFunctionEntry
  %load4 = load i32, i32* %param1, align 4
  %load5 = load i32, i32* %param2, align 4
  br i32 %load5, label %if.then6, label %if.else16

if.then6:                                         ; preds = %if.else
  %load7 = load i32, i32* %param2, align 4
  %load8 = load i32, i32* %param1, align 4
  %sub9 = sub nuw i32 %load7, %load8
  store i32 %sub9, i32* %localResult, align 4
  br label %whileCond

whileCond:                                        ; preds = %if.merge, %if.then6
  %load10 = load i32, i32* %localResult, align 4
  %load11 = load i32, i32* @GLOBAL_CONST, align 4
  br i32 %load11, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load12 = load i32, i32* %localResult, align 4
  %mul = mul nuw i32 %load12, 2
  store i32 %mul, i32* %localResult, align 4
  %load13 = load i32, i32* %localResult, align 4
  %load14 = load i32, i32* @globalVar, align 4
  br i32 %load14, label %if.then15, label %if.merge

if.then15:                                        ; preds = %whileBody
  br label %whileNext

if.merge:                                         ; preds = %unreachable, %whileBody
  br label %whileCond

whileNext:                                        ; preds = %if.then15, %whileCond
  br label %if.merge20

if.else16:                                        ; preds = %if.else
  %load17 = load i32, i32* %param1, align 4
  %load18 = load i32, i32* %param2, align 4
  %mul19 = mul nuw i32 %load17, %load18
  store i32 %mul19, i32* %localResult, align 4
  br label %if.merge20

if.merge20:                                       ; preds = %if.else16, %whileNext
  br label %if.merge21

if.merge21:                                       ; preds = %if.merge20, %if.then
  %load22 = load i32, i32* %localResult, align 4
  ret i32 %load22
}

define void @nestedBlocks() {
nestedBlocksEntry:
  %x = alloca i32, align 4
  store i32 5, i32* %x, align 4
  %y = alloca i32, align 4
  %load = load i32, i32* %x, align 4
  %add = add nuw i32 %load, 3
  store i32 %add, i32* %y, align 4
  %z = alloca i32, align 4
  %load1 = load i32, i32* %y, align 4
  %mul = mul nuw i32 %load1, 2
  store i32 %mul, i32* %z, align 4
  %load2 = load i32, i32* %z, align 4
  br i32 10, label %if.then, label %if.merge

if.then:                                          ; preds = %nestedBlocksEntry
  %load3 = load i32, i32* %z, align 4
  %sub = sub nuw i32 %load3, 1
  store i32 %sub, i32* %z, align 4
  br label %if.merge

if.merge:                                         ; preds = %if.then, %nestedBlocksEntry
  ret void
}

define i32 @factorial(i32 %0) {
factorialEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %load = load i32, i32* %n, align 4
  br i32 1, label %if.then, label %if.merge

if.then:                                          ; preds = %factorialEntry
  ret i32 1
  br label %if.merge

if.merge:                                         ; preds = %if.then, %factorialEntry
  %load1 = load i32, i32* %n, align 4
  %load2 = load i32, i32* %n, align 4
  %sub = sub nuw i32 %load2, 1
  %call_factorial = call i32 @factorial(i32 %sub)
  %mul = mul nuw i32 %load1, %call_factorial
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
  %add = add nuw i32 %load, %load1
  %load2 = load i32, i32* %a, align 4
  %load3 = load i32, i32* %b, align 4
  %sub = sub nuw i32 %load2, %load3
  %mul = mul nuw i32 %add, %sub
  store i32 %mul, i32* %temp, align 4
  %load4 = load i32, i32* %temp, align 4
  %load5 = load i32, i32* @GLOBAL_CONST, align 4
  %rem = srem i32 %load4, %load5
  store i32 %rem, i32* %temp, align 4
  %load6 = load i32, i32* %temp, align 4
  %load7 = load i32, i32* %b, align 4
  %add8 = add nuw i32 %load7, 1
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
  br label %whileCond

whileCond:                                        ; preds = %if.merge11, %if.then, %mainEntry
  %load2 = load i32, i32* %counter, align 4
  br i32 5, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load3 = load i32, i32* %result2, align 4
  %load4 = load i32, i32* %result1, align 4
  %load5 = load i32, i32* %counter, align 4
  %call_mixedOperations = call i32 @mixedOperations(i32 %load4, i32 %load5)
  %add = add nuw i32 %load3, %call_mixedOperations
  store i32 %add, i32* %result2, align 4
  %load6 = load i32, i32* %counter, align 4
  %add7 = add nuw i32 %load6, 1
  store i32 %add7, i32* %counter, align 4
  %load8 = load i32, i32* %counter, align 4
  br i32 3, label %if.then, label %if.merge

if.then:                                          ; preds = %whileBody
  br label %whileCond

if.merge:                                         ; preds = %unreachable, %whileBody
  %load9 = load i32, i32* %result2, align 4
  br i32 1000, label %if.then10, label %if.merge11

if.then10:                                        ; preds = %if.merge
  br label %whileNext

if.merge11:                                       ; preds = %unreachable, %if.merge
  br label %whileCond

whileNext:                                        ; preds = %if.then10, %whileCond
  call void @nestedBlocks()
  %finalResult = alloca i32, align 4
  %load12 = load i32, i32* %result2, align 4
  %rem = srem i32 %load12, 6
  %call_factorial = call i32 @factorial(i32 %rem)
  store i32 %call_factorial, i32* %finalResult, align 4
  %load13 = load i32, i32* %finalResult, align 4
  %load14 = load i32, i32* %result1, align 4
  %load15 = load i32, i32* %result2, align 4
  br i32 0, label %if.then16, label %if.else

if.then16:                                        ; preds = %whileNext
  %load17 = load i32, i32* %finalResult, align 4
  %load18 = load i32, i32* @globalVar, align 4
  %add19 = add nuw i32 %load17, %load18
  store i32 %add19, i32* %finalResult, align 4
  br label %if.merge22

if.else:                                          ; preds = %whileNext
  %load20 = load i32, i32* %finalResult, align 4
  %load21 = load i32, i32* @GLOBAL_CONST, align 4
  %sub = sub nuw i32 %load20, %load21
  store i32 %sub, i32* %finalResult, align 4
  br label %if.merge22

if.merge22:                                       ; preds = %if.else, %if.then16
  %load23 = load i32, i32* %finalResult, align 4
  ret i32 %load23
}
