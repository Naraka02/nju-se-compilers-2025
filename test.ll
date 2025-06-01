; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 0
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %sum, align 4
  %Add = add i32 %AccessLoad1, 20
  store i32 %Add, i32* %sum, align 4
  %AccessLoad2 = load i32, i32* %i, align 4
  %Add3 = add i32 %AccessLoad2, 1
  store i32 %Add3, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad4 = load i32, i32* %sum, align 4
  %Eq = icmp eq i32 %AccessLoad4, 20
  br i1 %Eq, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileMerge
  %AccessLoad5 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad5

IfMerge:                                          ; preds = %WhileMerge
  ret i32 0
}
