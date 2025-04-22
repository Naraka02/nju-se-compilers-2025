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
  %tobool = icmp ne i32 %tmp_, 0
  %lnot = xor i1 %tobool, true
  %lnot1 = xor i1 %lnot, true
  %zext = zext i1 %lnot1 to i32
  store i32 %zext, i32* %b, align 4
  ret i32 105
}
