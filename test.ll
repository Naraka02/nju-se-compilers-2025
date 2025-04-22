; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp sgt i32 %tmp_, 5
  br i1 %cmp, label %if.then, label %if.else8

if.then:                                          ; preds = %mainEntry
  %tmp_2 = load i32, i32* %b, align 4
  %cmp3 = icmp slt i32 %tmp_2, 30
  br i1 %cmp3, label %if.then1, label %if.else

if.then1:                                         ; preds = %if.then
  %tmp_4 = load i32, i32* %a, align 4
  %tmp_5 = load i32, i32* %b, align 4
  %add = add i32 %tmp_4, %tmp_5
  store i32 %add, i32* %a, align 4
  br label %if.end

if.else:                                          ; preds = %if.then
  %tmp_6 = load i32, i32* %a, align 4
  %tmp_7 = load i32, i32* %b, align 4
  %sub = sub i32 %tmp_6, %tmp_7
  store i32 %sub, i32* %a, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then1
  br label %if.end9

if.else8:                                         ; preds = %mainEntry
  store i32 0, i32* %a, align 4
  br label %if.end9

if.end9:                                          ; preds = %if.else8, %if.end
  %tmp_10 = load i32, i32* %a, align 4
  ret i32 %tmp_10
}
