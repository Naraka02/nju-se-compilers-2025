; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 0, i32* %x, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %x, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %x, align 4
  %Add = add i32 %AccessLoad1, 1
  store i32 %Add, i32* %x, align 4
  %AccessLoad2 = load i32, i32* %x, align 4
  %Eq = icmp eq i32 %AccessLoad2, 3
  br i1 %Eq, label %WhileMerge, label %WhileCond

WhileMerge:                                       ; preds = %WhileLoop, %WhileCond
  %AccessLoad3 = load i32, i32* %x, align 4
  %GT = icmp sgt i32 %AccessLoad3, 10
  br i1 %GT, label %IfTrue4, label %IfFalse7

IfTrue4:                                          ; preds = %WhileMerge
  %y = alloca i32, align 4
  %AccessLoad5 = load i32, i32* %x, align 4
  %Mul = mul i32 %AccessLoad5, 2
  store i32 %Mul, i32* %y, align 4
  %AccessLoad6 = load i32, i32* %y, align 4
  ret i32 %AccessLoad6

IfFalse7:                                         ; preds = %WhileMerge
  %AccessLoad9 = load i32, i32* %x, align 4
  ret i32 %AccessLoad9
}
