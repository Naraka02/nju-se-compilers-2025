; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %while.cond

while.cond:                                       ; preds = %mainEntry
  br i1 true, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %while.end

while.end:                                        ; preds = %while.body, %while.cond
  ret i32 0
}
