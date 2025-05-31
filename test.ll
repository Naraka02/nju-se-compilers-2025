; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  br i1 false, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %lnot = xor i1 true, true
  %zext = zext i1 %lnot to i32
  ret i32 %zext
}
