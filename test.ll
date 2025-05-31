; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 5, i32* %result, align 4
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %temp = alloca i32, align 4
  store i32 0, i32* %temp, align 4
  br label %if.else

while.cond:                                       ; preds = %if.end30, %if.end
  %tmp_14 = load i32, i32* %counter, align 4
  %cmp16 = icmp slt i32 %tmp_14, 3
  br i1 %cmp16, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %if.then19
  %0 = load i32, i32* %temp, align 4

while.end:                                        ; preds = %while.cond
  %tmp_36 = load i32, i32* %result, align 4
  %tmp_37 = load i32, i32* %temp, align 4
  %add38 = add nsw i32 %tmp_36, %tmp_37
  %add40 = add nsw i32 %add38, 3
  ret i32 %add40
}
