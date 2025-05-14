; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tobool = icmp ne i32 %tmp_, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  %tmp_1 = load i32, i32* %a, align 4
  %tobool2 = icmp ne i32 %tmp_1, 0
  %lnot = xor i1 %tobool2, true
  %zext = zext i1 %lnot to i32
  store i32 %zext, i32* %a, align 4
  br label %if.end

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_3 = load i32, i32* %a, align 4
  ret i32 %tmp_3
}
