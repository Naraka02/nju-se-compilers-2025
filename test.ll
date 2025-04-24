; ModuleID = 'module'
source_filename = "module"

define i32 @bar(i32 %x) {
barEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  ret i32 %tmp_
}

define i32 @foo(i32 %x) {
fooEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  %call_bar = call i32 @bar(i32 %tmp_)
  ret i32 %call_bar
}

define i32 @main() {
mainEntry:
  %call_foo = call i32 @foo(i32 0)
  ret i32 %call_foo
}
