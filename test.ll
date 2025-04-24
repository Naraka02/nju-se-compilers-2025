; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp ne i32 %tmp_, 0
  br i1 %cmp, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %mainEntry
  %tmp_1 = load i32, i32* %b, align 4
  %div = sdiv exact i32 %tmp_1, 0
  %cmp2 = icmp eq i32 %div, 1
  br i1 %cmp2, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  ret i32 1

if.else:                                          ; preds = %land.lhs.true, %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
