; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 4, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 5, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 6, i32* %c, align 4
  %d = alloca i32, align 4
  store i32 7, i32* %d, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_ = load i32, i32* %d, align 4
  %cmp = icmp slt i32 %tmp_, 20
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %d, align 4
  %tmp_2 = load i32, i32* %a, align 4
  %tmp_3 = load i32, i32* %b, align 4
  %add = add nsw i32 %tmp_2, %tmp_3
  %mul = mul nsw i32 %tmp_1, %add
  %tmp_4 = load i32, i32* %c, align 4
  %div = sdiv i32 %mul, %tmp_4
  store i32 %div, i32* %d, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_5 = load i32, i32* %a, align 4
  %tmp_6 = load i32, i32* %b, align 4
  %add7 = add nsw i32 %tmp_5, %tmp_6
  %tmp_8 = load i32, i32* %c, align 4
  %add9 = add nsw i32 %add7, %tmp_8
  %tmp_10 = load i32, i32* %d, align 4
  %add11 = add nsw i32 %add9, %tmp_10
  ret i32 %add11
}
