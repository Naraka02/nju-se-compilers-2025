; ModuleID = 'module'
source_filename = "module"

@a = global i32 4
@b = global i32 9

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %temp = alloca i32, align 4
  store i32 36, i32* %temp, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad2 = load i32, i32* %temp, align 4
  %GT = icmp sgt i32 %AccessLoad2, 0
  br i1 %GT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* %temp, align 4
  %Mod = srem i32 %AccessLoad3, 4
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad4 = load i32, i32* %result, align 4
  %AccessLoad5 = load i32, i32* %temp, align 4
  %Div = sdiv i32 %AccessLoad5, 2
  %Add = add i32 %AccessLoad4, %Div
  store i32 %Add, i32* %result, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad6 = load i32, i32* %result, align 4
  %AccessLoad7 = load i32, i32* %temp, align 4
  %Mod8 = srem i32 %AccessLoad7, 5
  %Sub = sub i32 %AccessLoad6, %Mod8
  store i32 %Sub, i32* %result, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad9 = load i32, i32* %temp, align 4
  %Sub10 = sub i32 %AccessLoad9, 1
  store i32 %Sub10, i32* %temp, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad11 = load i32, i32* %result, align 4
  ret i32 %AccessLoad11
}
