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
  br i1 true, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %mainEntry
  store i32 150, i32* %c, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %mainEntry
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad10 = load i32, i32* %c, align 4
  %Eq = icmp eq i32 %AccessLoad10, 150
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
