; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  br i1 true, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %mainEntry
  store i32 15, i32* %a, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %mainEntry
  store i32 15, i32* %b, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad4 = load i32, i32* %a, align 4
  %Eq = icmp eq i32 %AccessLoad4, 15
  br i1 %Eq, label %IfTrue5, label %IfFalse7

IfTrue5:                                          ; preds = %IfMerge
  %AccessLoad6 = load i32, i32* %b, align 4
  ret i32 %AccessLoad6

IfFalse7:                                         ; preds = %IfMerge
  %AccessLoad8 = load i32, i32* %a, align 4
  ret i32 %AccessLoad8

IfMerge9:                                         ; No predecessors!
  ret i32 0
}
