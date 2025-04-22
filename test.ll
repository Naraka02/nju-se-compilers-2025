; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 0, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp eq i32 %tmp_, 5
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  br label %if.end

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_1 = load i32, i32* %b, align 4
  %tmp_2 = load i32, i32* %a, align 4
  %tmp_3 = load i32, i32* %b, align 4
  %add = add i32 %tmp_2, %tmp_3
  ret i32 %add
  ret i32 0
}
