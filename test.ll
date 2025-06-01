; ModuleID = 'module'
source_filename = "module"

@g = global i32 10

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %temp = alloca i32, align 4
  store i32 1, i32* %temp, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 6
  br i1 %LT, label %WhileLoop, label %WhileMerge16

WhileLoop:                                        ; preds = %WhileCond
  store i32 1, i32* %temp, align 4
  store i32 1, i32* %j, align 4
  br label %WhileCond1

WhileCond1:                                       ; preds = %WhileLoop4, %WhileLoop
  %AccessLoad2 = load i32, i32* %j, align 4
  %AccessLoad3 = load i32, i32* %i, align 4
  %LE = icmp sle i32 %AccessLoad2, %AccessLoad3
  br i1 %LE, label %WhileLoop4, label %WhileMerge

WhileLoop4:                                       ; preds = %WhileCond1
  %AccessLoad5 = load i32, i32* %temp, align 4
  %AccessLoad6 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad5, %AccessLoad6
  store i32 %Mul, i32* %temp, align 4
  %AccessLoad7 = load i32, i32* %j, align 4
  %Add = add i32 %AccessLoad7, 1
  store i32 %Add, i32* %j, align 4
  br label %WhileCond1

WhileMerge:                                       ; preds = %WhileCond1
  %AccessLoad8 = load i32, i32* %i, align 4
  %Mod = srem i32 %AccessLoad8, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileMerge
  %AccessLoad9 = load i32, i32* %result, align 4
  %AccessLoad10 = load i32, i32* %temp, align 4
  %Add11 = add i32 %AccessLoad9, %AccessLoad10
  store i32 %Add11, i32* %result, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileMerge
  %AccessLoad12 = load i32, i32* %result, align 4
  %AccessLoad13 = load i32, i32* %temp, align 4
  %Sub = sub i32 %AccessLoad12, %AccessLoad13
  store i32 %Sub, i32* %result, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad14 = load i32, i32* %i, align 4
  %Add15 = add i32 %AccessLoad14, 1
  store i32 %Add15, i32* %i, align 4
  br label %WhileCond

WhileMerge16:                                     ; preds = %WhileCond
  %AccessLoad17 = load i32, i32* %result, align 4
  ret i32 %AccessLoad17
}
