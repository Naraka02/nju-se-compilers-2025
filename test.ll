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
  ret i32 0
}
