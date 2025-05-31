; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %if.else

if.then:                                          ; preds = <null operand!>
  br label %while.cond

while.cond:                                       ; preds = %while.body, %if.then
  br label %while.body

while.body:                                       ; preds = %while.cond, <null operand!>
  br label %while.cond

while.end:                                        ; preds = <null operand!>
  store i32 20, i32* %i, align 4
  br label %if.end

if.else:                                          ; preds = %mainEntry, <null operand!>
  store i32 10, i32* %i, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %while.end
  %tmp_1 = load i32, i32* %i, align 4
  ret i32 %tmp_1
}
