; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 50, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 100, i32* %y, align 4
  br i1 true, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %mainEntry
  store i32 75, i32* %x, align 4
  store i32 75, i32* %y, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %mainEntry
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad4 = load i32, i32* %x, align 4
  %AccessLoad5 = load i32, i32* %y, align 4
  %Eq6 = icmp eq i32 %AccessLoad4, %AccessLoad5
  br i1 %Eq6, label %IfTrue7, label %IfFalse12

IfTrue7:                                          ; preds = %IfMerge
  %AccessLoad8 = load i32, i32* %x, align 4
  %AccessLoad9 = load i32, i32* %y, align 4
  %Add10 = add i32 %AccessLoad8, %AccessLoad9
  %Mul11 = mul i32 %Add10, 2
  %Div = sdiv i32 %Mul11, 30
  ret i32 %Div

IfFalse12:                                        ; preds = %IfMerge
  br label %IfMerge13

IfMerge13:                                        ; preds = %IfFalse12
  ret i32 0
}
