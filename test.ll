; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 3, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 2, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 1, i32* %c, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tmp_1 = load i32, i32* %b, align 4
  %cmp = icmp sgt i32 %tmp_, %tmp_1
  %tmp_2 = load i32, i32* %c, align 4
  %conv = zext i1 %cmp to i32
  %cmp3 = icmp sgt i32 %conv, %tmp_2
  br i1 %cmp3, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  ret i32 1

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
