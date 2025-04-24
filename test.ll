; ModuleID = 'module'
source_filename = "module"

@counter = global i32 0

define i32 @increment() {
incrementEntry:
  %tmp_ = load i32, i32* @counter, align 4
  %add = add i32 %tmp_, 1
  store i32 %add, i32* @counter, align 4
  ret i32 0
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp ne i32 %tmp_, 0
  br i1 %cmp, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %mainEntry
  %call_increment = call i32 @increment()
  %cmp1 = icmp ne i32 %call_increment, 0
  br i1 %cmp1, label %if.then, label %if.else

if.then:                                          ; preds = %land.lhs.true
  ret i32 1

if.else:                                          ; preds = %land.lhs.true, %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else
  %tmp_2 = load i32, i32* @counter, align 4
  ret i32 %tmp_2
}
