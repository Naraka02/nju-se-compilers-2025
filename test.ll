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
  br i1 %cmp, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  %tmp_4 = load i32, i32* %b, align 4
  %cmp5 = icmp slt i32 %tmp_4, 30
  br i1 %cmp5, label %if.then1, label %if.else2

if.else:                                          ; preds = %mainEntry
  store i32 0, i32* %a, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.end3
  %tmp_10 = load i32, i32* %a, align 4
  ret i32 %tmp_10

if.then1:                                         ; preds = %if.then
  %tmp_6 = load i32, i32* %a, align 4
  %tmp_7 = load i32, i32* %b, align 4
  %add = add i32 %tmp_6, %tmp_7
  store i32 %add, i32* %a, align 4
  br label %if.end3

if.else2:                                         ; preds = %if.then
  %tmp_8 = load i32, i32* %a, align 4
  %tmp_9 = load i32, i32* %b, align 4
  %sub = sub i32 %tmp_8, %tmp_9
  store i32 %sub, i32* %a, align 4
  br label %if.end3

if.end3:                                          ; preds = %if.else2, %if.then1
  br label %if.end
}
