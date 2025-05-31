; ModuleID = 'module'
source_filename = "module"

@g1 = global i32 2
@g2 = global i32 3

define i32 @main() {
mainEntry:
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  br i1 true, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i32 1
}
