; ModuleID = 'module'
source_filename = "module"

@counter = global i32 3

define i32 @change() {
changeEntry:
  %tmp_ = load i32, i32* @counter, align 4
  %sub = sub i32 %tmp_, 1
  store i32 %sub, i32* @counter, align 4
  %tmp_1 = load i32, i32* @counter, align 4
  ret i32 %tmp_1
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 1, i32* %c, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tobool = icmp ne i32 %tmp_, 0
  br i1 %tobool, label %land.lhs.true, label %lor.lhs.false

land.lhs.true:                                    ; preds = %mainEntry
  %call_change = call i32 @change()
  %cmp = icmp sgt i32 %call_change, 0
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %mainEntry
  %tmp_1 = load i32, i32* %b, align 4
  %tobool2 = icmp ne i32 %tmp_1, 0
  br i1 %tobool2, label %land.lhs.true3, label %if.else

land.lhs.true3:                                   ; preds = %lor.lhs.false
  %tmp_4 = load i32, i32* %c, align 4
  %tobool5 = icmp ne i32 %tmp_4, 0
  br i1 %tobool5, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true3, %land.lhs.true
  %tmp_6 = load i32, i32* @counter, align 4
  ret i32 %tmp_6

if.else:                                          ; preds = %land.lhs.true3, %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
