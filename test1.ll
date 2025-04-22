; ModuleID = 'module'
source_filename = "module"

@count = global i32 0
@n = global i32 3

define void @hanoi(i32 %n, i32 %source, i32 %target, i32 %auxiliary) {
hanoiEntry:
  %n.addr = alloca i32, align 4
  store i32 %n, i32* %n.addr, align 4
  %source.addr = alloca i32, align 4
  store i32 %source, i32* %source.addr, align 4
  %target.addr = alloca i32, align 4
  store i32 %target, i32* %target.addr, align 4
  %auxiliary.addr = alloca i32, align 4
  store i32 %auxiliary, i32* %auxiliary.addr, align 4
  %tmp_ = load i32, i32* %n.addr, align 4
  %cmp = icmp eq i32 %tmp_, 1
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %hanoiEntry
  %tmp_1 = load i32, i32* @count, align 4
  %add = add i32 %tmp_1, 1
  store i32 %add, i32* @count, align 4
  ret void
  br label %if.end

if.else:                                          ; preds = %hanoiEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_2 = load i32, i32* %n.addr, align 4
  %sub = sub i32 %tmp_2, 1
  %tmp_3 = load i32, i32* %source.addr, align 4
  %tmp_4 = load i32, i32* %auxiliary.addr, align 4
  %tmp_5 = load i32, i32* %target.addr, align 4
  call void @hanoi(i32 %sub, i32 %tmp_3, i32 %tmp_4, i32 %tmp_5)
  %tmp_6 = load i32, i32* @count, align 4
  %add7 = add i32 %tmp_6, 1
  store i32 %add7, i32* @count, align 4
  %tmp_8 = load i32, i32* %n.addr, align 4
  %sub9 = sub i32 %tmp_8, 1
  %tmp_10 = load i32, i32* %auxiliary.addr, align 4
  %tmp_11 = load i32, i32* %target.addr, align 4
  %tmp_12 = load i32, i32* %source.addr, align 4
  call void @hanoi(i32 %sub9, i32 %tmp_10, i32 %tmp_11, i32 %tmp_12)
  ret void
}

define i32 @main() {
mainEntry:
  %tmp_ = load i32, i32* @n, align 4
  call void @hanoi(i32 %tmp_, i32 1, i32 3, i32 2)
  %tmp_1 = load i32, i32* @count, align 4
  ret i32 %tmp_1
  ret i32 0
}
