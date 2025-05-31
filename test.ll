; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %temp = alloca i32, align 4
  store i32 0, i32* %temp, align 4
  store i32 5, i32* %temp, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_14 = load i32, i32* %counter, align 4
  %cmp16 = icmp slt i32 %tmp_14, 3
  br i1 %cmp16, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_20 = load i32, i32* %temp, align 4
  %add22 = add nsw i32 %tmp_20, 10
  store i32 %add22, i32* %temp, align 4
  %tmp_31 = load i32, i32* %counter, align 4
  %add32 = add nsw i32 %tmp_31, 1
  store i32 %add32, i32* %counter, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_37 = load i32, i32* %temp, align 4
  %add38 = add nsw i32 10, %tmp_37
  %add40 = add nsw i32 %add38, 3
  ret i32 %add40
}
