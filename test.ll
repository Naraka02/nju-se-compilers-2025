; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 0, i32* %x, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 3
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %i, align 4
  %Mod = srem i32 %AccessLoad1, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %x, align 4
  %Add = add i32 %AccessLoad2, 1
  store i32 %Add, i32* %x, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad3 = load i32, i32* %x, align 4
  %Add4 = add i32 %AccessLoad3, 2
  store i32 %Add4, i32* %x, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad5 = load i32, i32* %i, align 4
  %Add6 = add i32 %AccessLoad5, 1
  store i32 %Add6, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad7 = load i32, i32* %x, align 4
  ret i32 %AccessLoad7
}
