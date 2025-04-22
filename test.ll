; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 10, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %cmp = icmp sgt i32 %tmp_, 0
  br i1 %cmp, label %land.lhs.true, label %if.else

if.then:                                          ; preds = %land.lhs.true
  ret i32 1
  br label %if.end

if.else:                                          ; preds = %land.lhs.true, %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 0

land.lhs.true:                                    ; preds = %mainEntry
  %tmp_1 = load i32, i32* %b, align 4
  %cmp2 = icmp slt i32 %tmp_1, 20
  br i1 %cmp2, label %if.then, label %if.else
}
