; ModuleID = 'module'
source_filename = "module"

@global = global i32 100

define void @modify() {
modifyEntry:
  ret void
}

define i32 @main() {
mainEntry:
  call void @modify()
  %a = alloca i32, align 4
  store i32 3, i32* %a, align 4
  %b = alloca i32, align 4
  %tmp_ = load i32, i32* %a, align 4
  %neg = sub i32 0, %tmp_
  %neg1 = sub i32 0, %neg
  store i32 %neg1, i32* %b, align 4
  ret i32 105
}
