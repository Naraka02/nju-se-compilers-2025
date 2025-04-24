; ModuleID = 'module'
source_filename = "module"

@flag = global i32 0

define i32 @set_flag() {
set_flagEntry:
  store i32 1, i32* @flag, align 4
  ret i32 0
}

define i32 @main() {
mainEntry:
  br i1 true, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %mainEntry
  %call_set_flag = call i32 @set_flag()
  %tobool = icmp ne i32 %call_set_flag, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %lor.lhs.false, %mainEntry
  %tmp_ = load i32, i32* @flag, align 4
  ret i32 %tmp_

if.else:                                          ; preds = %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 -1
}
