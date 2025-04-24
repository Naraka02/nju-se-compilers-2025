; ModuleID = 'module'
source_filename = "module"

define i32 @bar(i32 %x) {
barEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  %tobool = icmp ne i32 %tmp_, 0
  %lnot = xor i1 %tobool, true
  %lnot1 = xor i1 %lnot, true
  %zext = zext i1 %lnot1 to i32
  ret i32 %zext
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  %call_bar = call i32 @bar(i32 0)
  %tobool = icmp ne i32 %call_bar, 0
  %lnot = xor i1 %tobool, true
  %lnot1 = xor i1 %lnot, true
  %zext = zext i1 %lnot1 to i32
  store i32 %zext, i32* %a, align 4
  %call_bar2 = call i32 @bar(i32 0)
  ret i32 %call_bar2
}
