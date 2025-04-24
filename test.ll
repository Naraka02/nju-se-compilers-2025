; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_, 10
  br i1 %cmp, label %land.lhs.true, label %while.end

land.lhs.true:                                    ; preds = %while.cond
  %tmp_1 = load i32, i32* %i, align 4
  %div = sdiv i32 %tmp_1, 1
  %cmp2 = icmp slt i32 %div, 5
  br i1 %cmp2, label %while.body, label %while.end

while.body:                                       ; preds = %land.lhs.true
  %tmp_3 = load i32, i32* %i, align 4
  %add = add i32 %tmp_3, 1
  store i32 %add, i32* %i, align 4
  br label %while.cond

while.end:                                        ; preds = %land.lhs.true, %while.cond
  %tmp_4 = load i32, i32* %i, align 4
  ret i32 %tmp_4
}
