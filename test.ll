; ModuleID = 'module'
source_filename = "module"

@LOG_LEVEL = global i32 0
@MAX_COUNT = global i32 5
@BASE_VALUE = global i32 10

define i32 @main() {
mainEntry:
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %count, align 4
  %AccessLoad1 = load i32, i32* @MAX_COUNT, align 4
  %LT = icmp slt i32 %AccessLoad, %AccessLoad1
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* @LOG_LEVEL, align 4
  %GT = icmp sgt i32 %AccessLoad2, 0
  br i1 %GT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %temp = alloca i32, align 4
  %AccessLoad3 = load i32, i32* %count, align 4
  %Mul = mul i32 %AccessLoad3, 10
  store i32 %Mul, i32* %temp, align 4
  %AccessLoad4 = load i32, i32* %sum, align 4
  %AccessLoad5 = load i32, i32* %temp, align 4
  %Sub = sub i32 %AccessLoad4, %AccessLoad5
  store i32 %Sub, i32* %sum, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad6 = load i32, i32* %sum, align 4
  %AccessLoad7 = load i32, i32* %count, align 4
  %AccessLoad8 = load i32, i32* @BASE_VALUE, align 4
  %Mul9 = mul i32 %AccessLoad7, %AccessLoad8
  %Add = add i32 %AccessLoad6, %Mul9
  store i32 %Add, i32* %sum, align 4
  %AccessLoad10 = load i32, i32* %count, align 4
  %Add11 = add i32 %AccessLoad10, 1
  store i32 %Add11, i32* %count, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad12 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad12
  %AccessLoad13 = load i32, i32* @LOG_LEVEL, align 4
  %GT14 = icmp sgt i32 %AccessLoad13, 0
  br i1 %GT14, label %IfTrue15, label %IfFalse16

IfTrue15:                                         ; preds = %WhileMerge
  %unused = alloca i32, align 4
  store i32 100, i32* %unused, align 4
  br label %IfMerge17

IfFalse16:                                        ; preds = %WhileMerge
  br label %IfMerge17

IfMerge17:                                        ; preds = %IfFalse16, %IfTrue15
}
