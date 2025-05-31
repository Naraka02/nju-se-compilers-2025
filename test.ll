; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  store i32 0, i32* %final_result, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_13 = load i32, i32* %final_result, align 4
  %cmp14 = icmp sgt i32 %tmp_13, -1
  br i1 %cmp14, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  store i32 -2, i32* %final_result, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_15 = load i32, i32* %final_result, align 4
  ret i32 %tmp_15
}
