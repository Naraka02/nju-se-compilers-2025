; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge15

WhileLoop:                                        ; preds = %WhileCond
  store i32 0, i32* %j, align 4
  br label %WhileCond1

WhileCond1:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad2 = load i32, i32* %j, align 4
  %LT3 = icmp slt i32 %AccessLoad2, 5
  br i1 %LT3, label %WhileLoop4, label %WhileMerge

WhileLoop4:                                       ; preds = %WhileCond1
  %AccessLoad5 = load i32, i32* %i, align 4
  %Eq = icmp eq i32 %AccessLoad5, 2
  br i1 %Eq, label %IfMerge, label %IfFalse

IfFalse:                                          ; preds = %WhileLoop4
  %AccessLoad8 = load i32, i32* %sum, align 4
  %AccessLoad9 = load i32, i32* %i, align 4
  %AccessLoad10 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad9, %AccessLoad10
  %Add = add i32 %AccessLoad8, %Mul
  store i32 %Add, i32* %sum, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %WhileLoop4, %IfFalse
  %AccessLoad11 = load i32, i32* %j, align 4
  %Add12 = add i32 %AccessLoad11, 1
  store i32 %Add12, i32* %j, align 4
  br label %WhileCond1

WhileMerge:                                       ; preds = %WhileCond1
  %AccessLoad13 = load i32, i32* %i, align 4
  %Add14 = add i32 %AccessLoad13, 1
  store i32 %Add14, i32* %i, align 4
  br label %WhileCond

WhileMerge15:                                     ; preds = %WhileCond
  %AccessLoad16 = load i32, i32* %sum, align 4
  %LT17 = icmp slt i32 %AccessLoad16, 0
  br i1 %LT17, label %IfTrue18, label %IfMerge22

IfTrue18:                                         ; preds = %WhileMerge15
  %AccessLoad19 = load i32, i32* %sum, align 4
  %Add20 = add i32 %AccessLoad19, 100
  store i32 %Add20, i32* %sum, align 4
  br label %IfMerge22

IfMerge22:                                        ; preds = %WhileMerge15, %IfTrue18
  %AccessLoad23 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad23
}
