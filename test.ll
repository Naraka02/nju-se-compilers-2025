; ModuleID = 'module'
source_filename = "module"

@MODE = global i32 1
@VALUE_A = global i32 5
@VALUE_B = global i32 10

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %IfMerge, %mainEntry
  %AccessLoad2 = load i32, i32* @VALUE_A, align 4
  %GT3 = icmp sgt i32 10, %AccessLoad2
  br i1 %GT3, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad4 = load i32, i32* @VALUE_A, align 4
  %Mod = srem i32 %AccessLoad4, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue5, label %IfFalse

IfTrue5:                                          ; preds = %WhileLoop
  %AccessLoad6 = load i32, i32* %result, align 4
  %AccessLoad7 = load i32, i32* @VALUE_A, align 4
  %Add = add i32 %AccessLoad6, %AccessLoad7
  store i32 %Add, i32* %result, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad8 = load i32, i32* %result, align 4
  %Add9 = add i32 %AccessLoad8, 1
  store i32 %Add9, i32* %result, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue5
  %AccessLoad10 = load i32, i32* @VALUE_A, align 4
  %Add11 = add i32 %AccessLoad10, 1
  store i32 %Add11, i32* @VALUE_A, align 4
  %AccessLoad12 = load i32, i32* @VALUE_A, align 4
  %LT = icmp slt i32 %AccessLoad12, 10
  br i1 %LT, label %WhileCond, label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad20 = load i32, i32* %result, align 4
  %Add22 = add i32 %AccessLoad20, 1
  ret i32 %Add22
}
