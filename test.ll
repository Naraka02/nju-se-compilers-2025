; ModuleID = 'module'
source_filename = "module"

@g_var = global i32 0

define i32 @main() {
mainEntry:
  %tmp = load i32, i32* @g_var, align 4
  %cmp = icmp eq i32 %tmp, 0
  %tmp1 = zext i1 %cmp to i32
  %cmp1 = icmp ne i32 %tmp1, 0
  br i1 %cmp1, label %true, label %false
  ret void
}
