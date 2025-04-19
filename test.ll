; ModuleID = 'module'
source_filename = "module"

define i32 @factorial(i32 %0) {
factorialEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %result = alloca i32, align 4
  store i32 1, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %whileCond

whileCond:                                        ; preds = %if.merge, %factorialEntry
  %load = load i32, i32* %i, align 4
  %load1 = load i32, i32* %n, align 4
  br i32 %load1, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load2 = load i32, i32* %result, align 4
  %load3 = load i32, i32* %i, align 4
  %mul = mul nuw i32 %load2, %load3
  store i32 %mul, i32* %result, align 4
  %load4 = load i32, i32* %i, align 4
  %add = add nuw i32 %load4, 1
  store i32 %add, i32* %i, align 4
  %load5 = load i32, i32* %i, align 4
  br i32 10, label %if.then, label %if.merge

if.then:                                          ; preds = %whileBody
  br label %whileNext

if.merge:                                         ; preds = %unreachable, %whileBody
  br label %whileCond

whileNext:                                        ; preds = %if.then, %whileCond
  %load6 = load i32, i32* %result, align 4
  ret i32 %load6
}

define i32 @main() {
mainEntry:
  %limit = alloca i32, align 4
  store i32 5, i32* %limit, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %whileCond

whileCond:                                        ; preds = %whileBody, %mainEntry
  %load = load i32, i32* %j, align 4
  %load1 = load i32, i32* %limit, align 4
  br i32 %load1, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %load2 = load i32, i32* %sum, align 4
  %load3 = load i32, i32* %j, align 4
  %call_factorial = call i32 @factorial(i32 %load3)
  %add = add nuw i32 %load2, %call_factorial
  store i32 %add, i32* %sum, align 4
  %load4 = load i32, i32* %j, align 4
  %add5 = add nuw i32 %load4, 1
  store i32 %add5, i32* %j, align 4
  br label %whileCond

whileNext:                                        ; preds = %whileCond
  %load6 = load i32, i32* %sum, align 4
  ret i32 %load6
}
