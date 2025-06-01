; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 5, i32* %x, align 4
  br i1 false, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %mainEntry
  store i32 6, i32* %x, align 4
  ret i32 6

IfFalse:                                          ; preds = %mainEntry
  store i32 4, i32* %x, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge9, %IfMerge
  %AccessLoad5 = load i32, i32* %x, align 4
  %LT = icmp slt i32 %AccessLoad5, 10
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad6 = load i32, i32* %x, align 4
  %Eq = icmp eq i32 %AccessLoad6, 4
  br i1 %Eq, label %IfTrue7, label %IfFalse8

IfTrue7:                                          ; preds = %WhileLoop
  store i32 100, i32* %x, align 4
  br label %WhileMerge

IfFalse8:                                         ; preds = %WhileLoop
  br label %IfMerge9

IfMerge9:                                         ; preds = %IfFalse8
  %AccessLoad10 = load i32, i32* %x, align 4
  %Add11 = add i32 %AccessLoad10, 2
  store i32 %Add11, i32* %x, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %IfTrue7, %WhileCond
  %AccessLoad12 = load i32, i32* %x, align 4
  ret i32 %AccessLoad12
}
