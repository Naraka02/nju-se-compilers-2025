; ModuleID = 'module'
source_filename = "module"

@a = global i32 5

define i32 @check(i32 %x) {
checkEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  ret i32 %tmp_
}

define void @change() {
changeEntry:
  ret void
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 3, i32* %a, align 4
  %b = alloca i32, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tobool = icmp ne i32 %tmp_, 0
  %lnot = xor i1 %tobool, true
  %zext = zext i1 %lnot to i32
  store i32 %zext, i32* %b, align 4
  %tmp_1 = load i32, i32* %a, align 4
  %tobool2 = icmp ne i32 %tmp_1, 0
  br i1 %tobool2, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %mainEntry
  %tmp_3 = load i32, i32* %b, align 4
  %call_check = call i32 @check(i32 %tmp_3)
  %tobool4 = icmp ne i32 %call_check, 0
  br i1 %tobool4, label %if.then, label %if.else

if.then:                                          ; preds = %lor.lhs.false, %mainEntry
  %tmp_5 = load i32, i32* %a, align 4
  ret i32 %tmp_5

if.else:                                          ; preds = %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
