; ModuleID = 'module'
source_filename = "module"

@global = global i32 100

define void @modify() {
modifyEntry:
  %tmp_ = load i32, i32* @global, align 4
  %add = add i32 %tmp_, 10
  store i32 %add, i32* @global, align 4
  ret void
}

define i32 @main() {
mainEntry:
  call void @modify()
  %tmp_ = load i32, i32* @global, align 4
  ret i32 %tmp_
  ret i32 0
}
