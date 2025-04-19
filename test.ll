; ModuleID = 'module'
source_filename = "module"

@a = global i32 0
@count = global i32 0

define i32 @main() {
entry:
  br label %while.cond

while.cond:                                       ; preds = %while.body, %entry
  %load = load i32, i32* @a, align 4
  br i32 0, label %while.body, label %while.exit

while.body:                                       ; preds = %while.cond
  br label %while.cond

while.exit:                                       ; preds = %while.cond
  %load1 = load i32, i32* @count, align 4
  ret i32 %load1
}
