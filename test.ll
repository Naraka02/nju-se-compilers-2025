; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 3, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tmp_1 = load i32, i32* %b, align 4
  %add = add nsw i32 %tmp_, %tmp_1
  %cmp = icmp sgt i32 %add, 3
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  %tmp_2 = load i32, i32* %a, align 4
  %tmp_3 = load i32, i32* %b, align 4
  %add4 = add nsw i32 %tmp_2, %tmp_3
  store i32 %add4, i32* %a, align 4
  br label %if.end

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_5 = load i32, i32* %a, align 4
  ret i32 %tmp_5
}
