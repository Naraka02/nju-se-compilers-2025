; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 6
  br i1 %LT, label %WhileLoop, label %WhileMerge22

WhileLoop:                                        ; preds = %WhileCond
  %j = alloca i32, align 4
  %AccessLoad2 = load i32, i32* %i, align 4
  store i32 %AccessLoad2, i32* %j, align 4
  br label %WhileCond3

WhileCond3:                                       ; preds = %IfFalse14, %IfTrue12, %WhileLoop
  %AccessLoad4 = load i32, i32* %j, align 4
  %LT6 = icmp slt i32 %AccessLoad4, 6
  br i1 %LT6, label %WhileLoop7, label %WhileMerge

WhileLoop7:                                       ; preds = %WhileCond3
  %AccessLoad8 = load i32, i32* %j, align 4
  %Eq = icmp eq i32 %AccessLoad8, 5
  br i1 %Eq, label %WhileMerge, label %IfFalse

IfFalse:                                          ; preds = %WhileLoop7
  %AccessLoad10 = load i32, i32* %j, align 4
  %Mod = srem i32 %AccessLoad10, 2
  %Eq11 = icmp eq i32 %Mod, 0
  br i1 %Eq11, label %IfTrue12, label %IfFalse14

IfTrue12:                                         ; preds = %IfFalse
  %AccessLoad13 = load i32, i32* %j, align 4
  %Add = add i32 %AccessLoad13, 1
  store i32 %Add, i32* %j, align 4
  br label %WhileCond3

IfFalse14:                                        ; preds = %IfFalse
  %AccessLoad16 = load i32, i32* %result, align 4
  %Add17 = add i32 %AccessLoad16, 1
  store i32 %Add17, i32* %result, align 4
  %AccessLoad18 = load i32, i32* %j, align 4
  %Add19 = add i32 %AccessLoad18, 1
  store i32 %Add19, i32* %j, align 4
  br label %WhileCond3

WhileMerge:                                       ; preds = %WhileLoop7, %WhileCond3
  %AccessLoad20 = load i32, i32* %i, align 4
  %Add21 = add i32 %AccessLoad20, 1
  store i32 %Add21, i32* %i, align 4
  br label %WhileCond

WhileMerge22:                                     ; preds = %WhileCond
  %AccessLoad23 = load i32, i32* %result, align 4
  ret i32 %AccessLoad23
}
