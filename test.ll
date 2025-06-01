; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 5, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 10, i32* %y, align 4
  %AccessLoad = load i32, i32* %x, align 4
  %AccessLoad1 = load i32, i32* %y, align 4
  %GE = icmp sge i32 %AccessLoad, %AccessLoad1
  br i1 %GE, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %mainEntry
  %AccessLoad2 = load i32, i32* %x, align 4
  %Add = add i32 %AccessLoad2, 1
  store i32 %Add, i32* %x, align 4
  %AccessLoad3 = load i32, i32* %x, align 4
  ret i32 %AccessLoad3

IfFalse:                                          ; preds = %mainEntry
  %AccessLoad4 = load i32, i32* %x, align 4
  %Sub = sub i32 %AccessLoad4, 1
  store i32 %Sub, i32* %x, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfFalse, %IfFalse8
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
  %AccessLoad10 = load i32, i32* %x, align 4
  %Add11 = add i32 %AccessLoad10, 2
  store i32 %Add11, i32* %x, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %IfTrue7, %WhileCond
  %AccessLoad12 = load i32, i32* %x, align 4
  ret i32 %AccessLoad12
}
