; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp sgt i32 %tmp_, 5
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  %tmp_1 = load i32, i32* %a, align 4
  %add = add i32 %tmp_1, 1
  store i32 %add, i32* %a, align 4
  br label %if.end

if.else:                                          ; preds = %mainEntry
  %tmp_2 = load i32, i32* %a, align 4
  %sub = sub i32 %tmp_2, 1
  store i32 %sub, i32* %a, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_3 = load i32, i32* %a, align 4
  ret i32 %tmp_3
}
