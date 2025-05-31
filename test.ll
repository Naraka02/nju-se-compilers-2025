; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %if.else

if.else:                                          ; preds = %mainEntry, <null operand!>
  store i32 10, i32* %i, align 4
  br label %if.end

if.end:                                           ; preds = %if.else
  %tmp_1 = load i32, i32* %i, align 4
  ret i32 %tmp_1
}
