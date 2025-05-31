; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  br i1 false, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_ = load i32, i32* %a, align 4
  %add = add nsw i32 %tmp_, 1
  store i32 %add, i32* %a, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  store i32 3, i32* %a, align 4
  %lnot = xor i1 true, true
  %zext = zext i1 %lnot to i32
  ret i32 %zext
}
