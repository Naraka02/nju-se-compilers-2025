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
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %IfMerge, label %WhileMerge

IfMerge:                                          ; preds = %WhileCond
  %AccessLoad6 = load i32, i32* %sum, align 4
  %AccessLoad7 = load i32, i32* %count, align 4
  %Mul9 = mul i32 %AccessLoad7, 10
  %Add = add i32 %AccessLoad6, %Mul9
  store i32 %Add, i32* %sum, align 4
  %AccessLoad10 = load i32, i32* %count, align 4
  %Add11 = add i32 %AccessLoad10, 1
  store i32 %Add11, i32* %count, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad12 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad12
  %AccessLoad13 = load i32, i32* %sum, align 4
  %GT14 = icmp sgt i32 %AccessLoad13, 0
  br i1 %GT14, label %IfMerge17, label %IfMerge17

IfMerge17:                                        ; preds = %WhileMerge, %WhileMerge
}
