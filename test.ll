; ModuleID = 'module'
source_filename = "module"

@side_effect = global i32 0

define i32 @risky() {
riskyEntry:
  store i32 1, i32* @side_effect, align 4
  ret i32 poison
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp ne i32 %tmp_, 0
  br i1 %cmp, label %land.lhs.true, label %lor.lhs.false

land.lhs.true:                                    ; preds = %mainEntry
  %call_risky = call i32 @risky()
  %tobool = icmp ne i32 %call_risky, 0
  br i1 %tobool, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %mainEntry
  %tmp_1 = load i32, i32* %b, align 4
  %cmp2 = icmp ne i32 %tmp_1, 0
  br i1 %cmp2, label %land.lhs.true3, label %if.else

land.lhs.true3:                                   ; preds = %lor.lhs.false
  %tmp_4 = load i32, i32* %a, align 4
  %cmp5 = icmp eq i32 %tmp_4, 0
  br i1 %cmp5, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true3, %land.lhs.true
  %tmp_6 = load i32, i32* @side_effect, align 4
  ret i32 %tmp_6

if.else:                                          ; preds = %land.lhs.true3, %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 -1
}
