; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %fib_a = alloca i32, align 4
  store i32 0, i32* %fib_a, align 4
  %fib_b = alloca i32, align 4
  store i32 1, i32* %fib_b, align 4
  %fib_temp = alloca i32, align 4
  store i32 0, i32* %fib_temp, align 4
  %fib_count = alloca i32, align 4
  store i32 1, i32* %fib_count, align 4
  %even_fib_sum = alloca i32, align 4
  store i32 0, i32* %even_fib_sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %fib_count, align 4
  %LT = icmp slt i32 %AccessLoad, 15
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %fib_a, align 4
  %Mod = srem i32 %AccessLoad1, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad3 = load i32, i32* %fib_a, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  store i32 %Add, i32* %even_fib_sum, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad4 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad5 = load i32, i32* %fib_a, align 4
  %Div = sdiv i32 %AccessLoad5, 2
  %Sub = sub i32 %AccessLoad4, %Div
  store i32 %Sub, i32* %even_fib_sum, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad6 = load i32, i32* %fib_a, align 4
  %AccessLoad7 = load i32, i32* %fib_b, align 4
  %Add8 = add i32 %AccessLoad6, %AccessLoad7
  store i32 %Add8, i32* %fib_temp, align 4
  %AccessLoad9 = load i32, i32* %fib_b, align 4
  store i32 %AccessLoad9, i32* %fib_a, align 4
  %AccessLoad10 = load i32, i32* %fib_temp, align 4
  store i32 %AccessLoad10, i32* %fib_b, align 4
  %AccessLoad11 = load i32, i32* %fib_count, align 4
  %Add12 = add i32 %AccessLoad11, 1
  store i32 %Add12, i32* %fib_count, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad13 = load i32, i32* %fib_count, align 4
  ret i32 %AccessLoad13
}
