; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %flag = alloca i32, align 4
  store i32 0, i32* %flag, align 4
  %x = alloca i32, align 4
  store i32 0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 1, i32* %y, align 4
  %z = alloca i32, align 4
  store i32 0, i32* %z, align 4
  %tmp_ = load i32, i32* %x, align 4
  %cmp = icmp ne i32 %tmp_, 0
  br i1 %cmp, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %mainEntry
  %tmp_1 = load i32, i32* %y, align 4
  %cmp2 = icmp ne i32 %tmp_1, 1
  br i1 %cmp2, label %if.then, label %if.else

if.then:                                          ; preds = %lor.lhs.false, %mainEntry
  %tmp_3 = load i32, i32* %z, align 4
  br label %if.end

if.else:                                          ; preds = %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_4 = load i32, i32* %flag, align 4
  %div = sdiv exact i32 %tmp_4, 0
  ret i32 1
  ret i32 0
}
