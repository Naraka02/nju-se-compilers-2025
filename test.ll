; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %tmp_ = load i32, i32* %i, align 4
  %tobool = icmp ne i32 %tmp_, 0
  br i1 %tobool, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  br label %while.cond

while.cond:                                       ; preds = %while.body, %if.then
  br i1 true, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %while.cond

while.end:                                        ; preds = %while.cond
  store i32 20, i32* %i, align 4
  br label %if.end

if.else:                                          ; preds = %mainEntry
  store i32 10, i32* %i, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %while.end
  %tmp_1 = load i32, i32* %i, align 4
  ret i32 %tmp_1
}
