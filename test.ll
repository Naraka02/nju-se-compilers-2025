; ModuleID = 'module'
source_filename = "module"

@LOOP_LIMIT = global i32 100
@DIVISOR = global i32 7

define i32 @main() {
mainEntry:
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  %total = alloca i32, align 4
  store i32 0, i32* %total, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %count, align 4
  %LT = icmp slt i32 %AccessLoad, 100
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %count, align 4
  %Mod = srem i32 %AccessLoad2, 7
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad4 = load i32, i32* %total, align 4
  %Add = add i32 %AccessLoad4, 1
  store i32 %Add, i32* %total, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %WhileLoop, %IfTrue
  %AccessLoad5 = load i32, i32* %count, align 4
  %Add6 = add i32 %AccessLoad5, 1
  store i32 %Add6, i32* %count, align 4
  %AccessLoad7 = load i32, i32* %count, align 4
  %LE = icmp sle i32 %AccessLoad7, 100
  br i1 %LE, label %WhileCond, label %WhileMerge

WhileMerge:                                       ; preds = %IfMerge, %WhileCond
  %AccessLoad12 = load i32, i32* %total, align 4
  ret i32 %AccessLoad12
}
