; ModuleID = 'module'
source_filename = "module"

@global = global i32 10

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 10, i32* %x, align 4
  %z = alloca i32, align 4
  store i32 0, i32* %z, align 4
  br label %IfTrue

IfTrue:                                           ; preds = %mainEntry
  store i32 5, i32* %x, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %IfTrue
  %AccessLoad5 = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad5, 10
  br i1 %LT, label %WhileLoop, label %IfMerge21

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad6 = load i32, i32* %x, align 4
  %Mod = srem i32 %AccessLoad6, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue7, label %IfFalse

IfTrue7:                                          ; preds = %WhileLoop
  %AccessLoad8 = load i32, i32* %z, align 4
  %AccessLoad9 = load i32, i32* %x, align 4
  %Add = add i32 %AccessLoad8, %AccessLoad9
  store i32 %Add, i32* %z, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad10 = load i32, i32* %z, align 4
  %Add12 = add i32 %AccessLoad10, 5
  store i32 %Add12, i32* %z, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue7
  %AccessLoad13 = load i32, i32* %x, align 4
  %Sub14 = sub i32 %AccessLoad13, 1
  store i32 %Sub14, i32* %x, align 4
  %AccessLoad15 = load i32, i32* %i, align 4
  %Add16 = add i32 %AccessLoad15, 1
  store i32 %Add16, i32* %i, align 4
  br label %WhileCond

IfMerge21:                                        ; preds = %WhileCond, %IfFalse17
  %AccessLoad22 = load i32, i32* %z, align 4
  %AccessLoad23 = load i32, i32* %x, align 4
  %Add24 = add i32 %AccessLoad22, %AccessLoad23
  ret i32 %Add24
}
