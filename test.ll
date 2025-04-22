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
  ret i32 105
}
