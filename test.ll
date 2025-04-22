; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x = alloca i32, align 4
  store i32 5, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 15, i32* %y, align 4
  %tmp_ = load i32, i32* %x, align 4
  %cmp = icmp slt i32 %tmp_, 10
  br i1 %cmp, label %if.then, label %lor.lhs.false

if.then:                                          ; preds = %land.lhs.true, %mainEntry
  ret i32 1
  br label %if.end

lor.lhs.false:                                    ; preds = %mainEntry
  %tmp_1 = load i32, i32* %y, align 4
  %cmp2 = icmp sgt i32 %tmp_1, 20
  br i1 %cmp2, label %land.lhs.true, label %if.else

land.lhs.true:                                    ; preds = %lor.lhs.false
  %tmp_3 = load i32, i32* %y, align 4
  %rem = srem i32 %tmp_3, 2
  %cmp4 = icmp eq i32 %rem, 0
  br i1 %cmp4, label %if.then, label %if.else

if.else:                                          ; preds = %land.lhs.true, %lor.lhs.false
  ret i32 0
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 0
}
