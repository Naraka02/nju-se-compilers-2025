; ModuleID = 'module'
source_filename = "module"

@count = global i32 0
@n = global i32 3

define void @hanoi(i32 %0, i32 %1, i32 %2, i32 %3) {
hanoiEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %source = alloca i32, align 4
  store i32 %1, i32* %source, align 4
  %target = alloca i32, align 4
  store i32 %2, i32* %target, align 4
  %auxiliary = alloca i32, align 4
  store i32 %3, i32* %auxiliary, align 4
  %load = load i32, i32* %n, align 4
  %cmp = icmp eq i32 %load, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %hanoiEntry
  %load1 = load i32, i32* @count, align 4
  %add = add i32 %load1, 1
  store i32 %add, i32* @count, align 4
  ret void
  br label %if.end

if.else:                                          ; preds = %hanoiEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load2 = load i32, i32* %n, align 4
  %sub = sub i32 %load2, 1
  %load3 = load i32, i32* %source, align 4
  %load4 = load i32, i32* %auxiliary, align 4
  %load5 = load i32, i32* %target, align 4
  call void @hanoi(i32 %sub, i32 %load3, i32 %load4, i32 %load5)
  %load6 = load i32, i32* @count, align 4
  %add7 = add i32 %load6, 1
  store i32 %add7, i32* @count, align 4
  %load8 = load i32, i32* %n, align 4
  %sub9 = sub i32 %load8, 1
  %load10 = load i32, i32* %auxiliary, align 4
  %load11 = load i32, i32* %target, align 4
  %load12 = load i32, i32* %source, align 4
  call void @hanoi(i32 %sub9, i32 %load10, i32 %load11, i32 %load12)
  ret void
}

define i32 @main() {
mainEntry:
  %load = load i32, i32* @n, align 4
  call void @hanoi(i32 %load, i32 1, i32 3, i32 2)
  %load1 = load i32, i32* @count, align 4
  ret i32 %load1
  ret i32 0
}
