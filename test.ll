; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 100, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 50, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 0, i32* %c, align 4
  %AccessLoad = load i32, i32* %a, align 4
  %AccessLoad1 = load i32, i32* %b, align 4
  %GT = icmp sgt i32 %AccessLoad, %AccessLoad1
  br i1 %GT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %mainEntry
  %AccessLoad2 = load i32, i32* %a, align 4
  %AccessLoad3 = load i32, i32* %a, align 4
  %Mul = mul i32 %AccessLoad2, %AccessLoad3
  %AccessLoad4 = load i32, i32* %b, align 4
  %AccessLoad5 = load i32, i32* %b, align 4
  %Mul6 = mul i32 %AccessLoad4, %AccessLoad5
  %Sub = sub i32 %Mul, %Mul6
  %AccessLoad7 = load i32, i32* %a, align 4
  %AccessLoad8 = load i32, i32* %b, align 4
  %Sub9 = sub i32 %AccessLoad7, %AccessLoad8
  %Div = sdiv i32 %Sub, %Sub9
  store i32 %Div, i32* %c, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %mainEntry
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad10 = load i32, i32* %c, align 4
  %AccessLoad11 = load i32, i32* %a, align 4
  %AccessLoad12 = load i32, i32* %b, align 4
  %Add = add i32 %AccessLoad11, %AccessLoad12
  %Eq = icmp eq i32 %AccessLoad10, %Add
  br i1 %Eq, label %IfTrue13, label %IfFalse17

IfTrue13:                                         ; preds = %IfMerge
  %AccessLoad14 = load i32, i32* %c, align 4
  %Mul15 = mul i32 %AccessLoad14, 2
  %Div16 = sdiv i32 %Mul15, 3
  ret i32 %Div16

IfFalse17:                                        ; preds = %IfMerge
  br label %IfMerge18

IfMerge18:                                        ; preds = %IfFalse17
  ret i32 0
}
