; ModuleID = 'module'
source_filename = "module"

@g1 = global i32 2
@g2 = global i32 3

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %t = alloca i32, align 4
  store i32 0, i32* %t, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_, 15
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* %a, align 4
  %tmp_2 = load i32, i32* %b, align 4
  %add = add nsw i32 %tmp_1, %tmp_2
  store i32 %add, i32* %t, align 4
  %tmp_3 = load i32, i32* %b, align 4
  store i32 %tmp_3, i32* %a, align 4
  %tmp_4 = load i32, i32* %t, align 4
  store i32 %tmp_4, i32* %b, align 4
  %tmp_5 = load i32, i32* %i, align 4
  %add6 = add nsw i32 %tmp_5, 1
  store i32 %add6, i32* %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_7 = load i32, i32* %a, align 4
  %tmp_8 = load i32, i32* %b, align 4
  %add9 = add nsw i32 %tmp_7, %tmp_8
  ret i32 %add9
}
