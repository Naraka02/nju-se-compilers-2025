; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 10, i32* %y, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %y, align 4
  %GT = icmp sgt i32 %AccessLoad, 0
  br i1 %GT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %x, align 4
  %Add = add i32 %AccessLoad1, 1
  store i32 %Add, i32* %x, align 4
  %AccessLoad2 = load i32, i32* %y, align 4
  %Sub = sub i32 %AccessLoad2, 1
  store i32 %Sub, i32* %y, align 4
  %AccessLoad3 = load i32, i32* %x, align 4
  %Eq = icmp eq i32 %AccessLoad3, 5
  br i1 %Eq, label %WhileMerge, label %WhileCond

WhileMerge:                                       ; preds = %WhileLoop, %WhileCond
  %dead = alloca i32, align 4
  %AccessLoad5 = load i32, i32* %x, align 4
  %AccessLoad6 = load i32, i32* %y, align 4
  %Add7 = add i32 %AccessLoad5, %AccessLoad6
  store i32 %Add7, i32* %dead, align 4
  %AccessLoad8 = load i32, i32* %dead, align 4
  ret i32 %AccessLoad8
}
