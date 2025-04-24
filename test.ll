; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 0, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 1, i32* %c, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp eq i32 %tmp_, 1
  br i1 %cmp, label %land.lhs.true, label %lor.lhs.false

land.lhs.true:                                    ; preds = %mainEntry
  %tmp_1 = load i32, i32* %b, align 4
  %cmp2 = icmp eq i32 %tmp_1, 1
  br i1 %cmp2, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %mainEntry
  %tmp_3 = load i32, i32* %c, align 4
  %div = sdiv exact i32 %tmp_3, 0
  %cmp4 = icmp eq i32 %div, 1
  br i1 %cmp4, label %if.then, label %if.else

if.then:                                          ; preds = %lor.lhs.false, %land.lhs.true
  ret i32 1

if.else:                                          ; preds = %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
