; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %N = alloca i32, align 4
  store i32 100, i32* %N, align 4
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %unused = alloca i32, align 4
  store i32 0, i32* %unused, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 100
  br i1 %LT, label %WhileCond2, label %IfTrue21

WhileCond2:                                       ; preds = %WhileCond, %IfFalse
  %AccessLoad3 = load i32, i32* %j, align 4
  %AccessLoad4 = load i32, i32* %i, align 4
  %LT5 = icmp slt i32 %AccessLoad3, %AccessLoad4
  br i1 %LT5, label %IfFalse, label %WhileMerge

IfFalse:                                          ; preds = %WhileCond2
  %AccessLoad10 = load i32, i32* %unused, align 4
  %Add11 = add i32 %AccessLoad10, 1
  store i32 %Add11, i32* %unused, align 4
  %AccessLoad12 = load i32, i32* %j, align 4
  %Add13 = add i32 %AccessLoad12, 1
  store i32 %Add13, i32* %j, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %WhileCond2
  %temp = alloca i32, align 4
  %AccessLoad14 = load i32, i32* %i, align 4
  %AccessLoad15 = load i32, i32* %i, align 4
  %Mul16 = mul i32 %AccessLoad14, %AccessLoad15
  store i32 %Mul16, i32* %temp, align 4
  %AccessLoad17 = load i32, i32* %i, align 4
  %Add18 = add i32 %AccessLoad17, 1
  store i32 %Add18, i32* %i, align 4
  br label %WhileCond

IfTrue21:                                         ; preds = %WhileCond
  %AccessLoad22 = load i32, i32* %unused, align 4
  %Mul23 = mul i32 %AccessLoad22, 0
  ret i32 %Mul23
}
