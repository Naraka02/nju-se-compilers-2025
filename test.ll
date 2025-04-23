; ModuleID = 'module'
source_filename = "module"

define i32 @check(i32 %x) {
checkEntry:
  %x.addr = alloca i32, align 4
  store i32 %x, i32* %x.addr, align 4
  %tmp_ = load i32, i32* %x.addr, align 4
  ret i32 %tmp_
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 5, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 0, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tobool = icmp ne i32 %tmp_, 0
  %lnot = xor i1 %tobool, true
  br i1 %lnot, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %mainEntry
  %tmp_1 = load i32, i32* %b, align 4
  %call_check = call i32 @check(i32 %tmp_1)
  %tobool2 = icmp ne i32 %call_check, 0
  br i1 %tobool2, label %if.then, label %lor.lhs.false3

lor.lhs.false3:                                   ; preds = %lor.lhs.false
  %tmp_4 = load i32, i32* %a, align 4
  %tmp_5 = load i32, i32* %b, align 4
  %div = sdiv exact i32 %tmp_4, %tmp_5
  %cmp = icmp sgt i32 %div, 0
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %lor.lhs.false3, %lor.lhs.false, %mainEntry
  ret i32 1

if.else:                                          ; preds = %lor.lhs.false3
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
