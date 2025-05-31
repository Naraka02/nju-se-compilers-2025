; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %unused = alloca i32, align 4
  store i32 0, i32* %unused, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad, 100
  br i1 %LT, label %WhileCond2, label %WhileMerge21

WhileCond2:                                       ; preds = %WhileCond, %IfMerge
  %AccessLoad3 = load i32, i32* %j, align 4
  %AccessLoad4 = load i32, i32* %i, align 4
  %LT5 = icmp slt i32 %AccessLoad3, %AccessLoad4
  br i1 %LT5, label %WhileLoop6, label %WhileMerge

WhileLoop6:                                       ; preds = %WhileCond2
  %AccessLoad7 = load i32, i32* %j, align 4
  %AccessLoad8 = load i32, i32* %i, align 4
  %GT = icmp sgt i32 %AccessLoad7, %AccessLoad8
  br i1 %GT, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop6
  %AccessLoad9 = load i32, i32* %i, align 4
  %AccessLoad10 = load i32, i32* %j, align 4
  %Mul = mul i32 %AccessLoad9, %AccessLoad10
  %AccessLoad11 = load i32, i32* %counter, align 4
  %Add = add i32 %Mul, %AccessLoad11
  store i32 %Add, i32* %counter, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %WhileLoop6, %IfTrue
  %AccessLoad12 = load i32, i32* %unused, align 4
  %Add13 = add i32 %AccessLoad12, 1
  store i32 %Add13, i32* %unused, align 4
  %AccessLoad14 = load i32, i32* %j, align 4
  %Add15 = add i32 %AccessLoad14, 1
  store i32 %Add15, i32* %j, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %WhileCond2
  %AccessLoad16 = load i32, i32* %i, align 4
  %AccessLoad17 = load i32, i32* %i, align 4
  %Mul18 = mul i32 %AccessLoad16, %AccessLoad17
  %AccessLoad19 = load i32, i32* %i, align 4
  %Add20 = add i32 %AccessLoad19, 1
  store i32 %Add20, i32* %i, align 4
  br label %WhileCond

WhileMerge21:                                     ; preds = %WhileCond
  %AccessLoad22 = load i32, i32* %counter, align 4
  %Eq = icmp eq i32 %AccessLoad22, 0
  br i1 %Eq, label %IfTrue23, label %IfFalse26

IfTrue23:                                         ; preds = %WhileMerge21
  %AccessLoad24 = load i32, i32* %unused, align 4
  %Mul25 = mul i32 %AccessLoad24, 0
  ret i32 %Mul25

IfFalse26:                                        ; preds = %WhileMerge21
  %AccessLoad27 = load i32, i32* %counter, align 4
  ret i32 %AccessLoad27
}
