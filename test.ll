; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge17

WhileLoop:                                        ; preds = %WhileCond
  store i32 0, i32* %j, align 4
  br label %WhileCond1

WhileCond1:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad2 = load i32, i32* %j, align 4
  %LT3 = icmp slt i32 %AccessLoad2, 5
  br i1 %LT3, label %WhileLoop4, label %WhileMerge

WhileLoop4:                                       ; preds = %WhileCond1
  %AccessLoad5 = load i32, i32* %i, align 4
  %Eq = icmp eq i32 %AccessLoad5, 2
  br i1 %Eq, label %land.lhs.true, label %IfFalse

land.lhs.true:                                    ; preds = %WhileLoop4
  %AccessLoad6 = load i32, i32* %j, align 4
  %Eq7 = icmp eq i32 %AccessLoad6, 3
  br i1 %Eq7, label %IfMerge, label %IfFalse

IfFalse:                                          ; preds = %land.lhs.true, %WhileLoop4
  %AccessLoad10 = load i32, i32* %sum, align 4
  %AccessLoad11 = load i32, i32* %i, align 4
  %AccessLoad12 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad11, %AccessLoad12
  %Add = add i32 %AccessLoad10, %Mul
  store i32 %Add, i32* %sum, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %land.lhs.true, %IfFalse
  %AccessLoad13 = load i32, i32* %j, align 4
  %Add14 = add i32 %AccessLoad13, 1
  store i32 %Add14, i32* %j, align 4
  br label %WhileCond1

WhileMerge:                                       ; preds = %WhileCond1
  %AccessLoad15 = load i32, i32* %i, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %i, align 4
  br label %WhileCond

WhileMerge17:                                     ; preds = %WhileCond
  %AccessLoad18 = load i32, i32* %sum, align 4
  %LT19 = icmp slt i32 %AccessLoad18, 0
  br i1 %LT19, label %IfTrue20, label %IfMerge24

IfTrue20:                                         ; preds = %WhileMerge17
  %AccessLoad21 = load i32, i32* %sum, align 4
  %Add22 = add i32 %AccessLoad21, 100
  store i32 %Add22, i32* %sum, align 4
  br label %IfMerge24

IfMerge24:                                        ; preds = %WhileMerge17, %IfTrue20
  %AccessLoad25 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad25
}
