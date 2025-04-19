; ModuleID = 'module'
source_filename = "module"

@a = global i32 0
@count = global i32 0

define i32 @main() {
entry:
  br label %whileCond

whileCond:                                        ; preds = %whileBody, %entry
  %load = load i32, i32* @a, align 4
  br i32 0, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  br label %whileCond

whileNext:                                        ; preds = %whileCond
  %load1 = load i32, i32* @count, align 4
  ret i32 %load1
}
