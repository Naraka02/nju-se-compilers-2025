; ModuleID = 'module'
source_filename = "module"

@INT_MAX = global i32 2147483647
@INT_MIN = global i32 -2147483648

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 2147483647, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 -1, i32* %c, align 4
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge73, %mainEntry
  %AccessLoad1 = load i32, i32* %counter, align 4
  %LT = icmp slt i32 %AccessLoad1, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* %a, align 4
  %AccessLoad3 = load i32, i32* %b, align 4
  %Add = add i32 %AccessLoad2, %AccessLoad3
  %GT = icmp sgt i32 %Add, 2147483647
  br i1 %GT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad5 = load i32, i32* %result, align 4
  %Sub = sub i32 %AccessLoad5, 10
  store i32 %Sub, i32* %result, align 4
  %AccessLoad6 = load i32, i32* %c, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* %c, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad8 = load i32, i32* %a, align 4
  %Mul = mul i32 %AccessLoad8, 2
  %LE = icmp sle i32 %Mul, -2147483648
  br i1 %LE, label %IfTrue10, label %IfFalse12

IfTrue10:                                         ; preds = %IfMerge
  %AccessLoad11 = load i32, i32* %result, align 4
  %Div = sdiv i32 %AccessLoad11, 2
  store i32 %Div, i32* %result, align 4
  br label %IfMerge13

IfFalse12:                                        ; preds = %IfMerge
  br label %IfMerge13

IfMerge13:                                        ; preds = %IfFalse12, %IfTrue10
  %AccessLoad14 = load i32, i32* %c, align 4
  %Neq = icmp ne i32 %AccessLoad14, 0
  br i1 %Neq, label %IfTrue15, label %IfFalse32

IfTrue15:                                         ; preds = %IfMerge13
  %AccessLoad16 = load i32, i32* %result, align 4
  %AccessLoad17 = load i32, i32* %c, align 4
  %Mod = srem i32 %AccessLoad16, %AccessLoad17
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue18, label %IfFalse21

IfTrue18:                                         ; preds = %IfTrue15
  %AccessLoad19 = load i32, i32* %result, align 4
  %Add20 = add i32 %AccessLoad19, 1
  store i32 %Add20, i32* %result, align 4
  br label %IfMerge31

IfFalse21:                                        ; preds = %IfTrue15
  %AccessLoad22 = load i32, i32* %result, align 4
  %AccessLoad23 = load i32, i32* %c, align 4
  %Div24 = sdiv i32 %AccessLoad22, %AccessLoad23
  %LT25 = icmp slt i32 %Div24, -5
  br i1 %LT25, label %IfTrue26, label %IfFalse29

IfTrue26:                                         ; preds = %IfFalse21
  %AccessLoad27 = load i32, i32* %result, align 4
  %Mul28 = mul i32 %AccessLoad27, 2
  store i32 %Mul28, i32* %result, align 4
  br label %IfMerge30

IfFalse29:                                        ; preds = %IfFalse21
  br label %IfMerge30

IfMerge30:                                        ; preds = %IfFalse29, %IfTrue26
  br label %IfMerge31

IfMerge31:                                        ; preds = %IfMerge30, %IfTrue18
  br label %IfMerge33

IfFalse32:                                        ; preds = %IfMerge13
  br label %IfMerge33

IfMerge33:                                        ; preds = %IfFalse32, %IfMerge31
  %AccessLoad34 = load i32, i32* %b, align 4
  %Mul35 = mul i32 %AccessLoad34, 0
  %AccessLoad36 = load i32, i32* %result, align 4
  %Eq37 = icmp eq i32 %Mul35, %AccessLoad36
  br i1 %Eq37, label %IfTrue38, label %IfFalse41

IfTrue38:                                         ; preds = %IfMerge33
  %AccessLoad39 = load i32, i32* %result, align 4
  %Add40 = add i32 %AccessLoad39, 1
  store i32 %Add40, i32* %result, align 4
  br label %IfMerge42

IfFalse41:                                        ; preds = %IfMerge33
  br label %IfMerge42

IfMerge42:                                        ; preds = %IfFalse41, %IfTrue38
  %AccessLoad43 = load i32, i32* %a, align 4
  %AccessLoad44 = load i32, i32* %b, align 4
  %Sub45 = sub i32 %AccessLoad43, %AccessLoad44
  %GE = icmp sge i32 %Sub45, 2147483647
  br i1 %GE, label %IfTrue47, label %IfFalse52

IfTrue47:                                         ; preds = %IfMerge42
  %AccessLoad48 = load i32, i32* %result, align 4
  %Sub49 = sub i32 %AccessLoad48, 100
  store i32 %Sub49, i32* %result, align 4
  store i32 -1073741824, i32* %a, align 4
  br label %IfMerge63

IfFalse52:                                        ; preds = %IfMerge42
  %AccessLoad53 = load i32, i32* %c, align 4
  %Mul54 = mul i32 %AccessLoad53, 3
  %LE57 = icmp sle i32 %Mul54, -2147483643
  br i1 %LE57, label %IfTrue58, label %IfFalse61

IfTrue58:                                         ; preds = %IfFalse52
  %AccessLoad59 = load i32, i32* %result, align 4
  %Add60 = add i32 %AccessLoad59, 5
  store i32 %Add60, i32* %result, align 4
  br label %IfMerge62

IfFalse61:                                        ; preds = %IfFalse52
  br label %IfMerge62

IfMerge62:                                        ; preds = %IfFalse61, %IfTrue58
  br label %IfMerge63

IfMerge63:                                        ; preds = %IfMerge62, %IfTrue47
  %AccessLoad64 = load i32, i32* %counter, align 4
  %Mul65 = mul i32 %AccessLoad64, 4
  %GT66 = icmp sgt i32 %Mul65, 7
  br i1 %GT66, label %IfTrue67, label %IfFalse70

IfTrue67:                                         ; preds = %IfMerge63
  %AccessLoad68 = load i32, i32* %b, align 4
  %Sub69 = sub i32 %AccessLoad68, 2
  store i32 %Sub69, i32* %b, align 4
  br label %IfMerge73

IfFalse70:                                        ; preds = %IfMerge63
  %AccessLoad71 = load i32, i32* %c, align 4
  %Add72 = add i32 %AccessLoad71, 3
  store i32 %Add72, i32* %c, align 4
  br label %IfMerge73

IfMerge73:                                        ; preds = %IfFalse70, %IfTrue67
  %AccessLoad74 = load i32, i32* %counter, align 4
  %Add75 = add i32 %AccessLoad74, 1
  store i32 %Add75, i32* %counter, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad76 = load i32, i32* %result, align 4
  %Add78 = add i32 %AccessLoad76, 2147483647
  %Eq79 = icmp eq i32 %Add78, 0
  br i1 %Eq79, label %IfTrue80, label %IfFalse84

IfTrue80:                                         ; preds = %WhileMerge
  %AccessLoad81 = load i32, i32* %result, align 4
  %Mod82 = srem i32 %AccessLoad81, 7
  %Add83 = add i32 %Mod82, 1
  ret i32 %Add83

IfFalse84:                                        ; preds = %WhileMerge
  %AccessLoad86 = load i32, i32* %result, align 4
  %LT87 = icmp slt i32 -2147483648, %AccessLoad86
  br i1 %LT87, label %IfTrue88, label %IfFalse93

IfTrue88:                                         ; preds = %IfFalse84
  %AccessLoad89 = load i32, i32* %result, align 4
  %Sub91 = sub i32 %AccessLoad89, -2147483648
  %Mul92 = mul i32 %Sub91, 2
  ret i32 %Mul92

IfFalse93:                                        ; preds = %IfFalse84
  %AccessLoad96 = load i32, i32* %result, align 4
  %Add97 = add i32 1073741823, %AccessLoad96
  ret i32 %Add97
}
