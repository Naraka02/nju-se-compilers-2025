; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 5, i32* %result, align 4
  %temp = alloca i32, align 4
  store i32 0, i32* %temp, align 4
  br label %if.else

if.else:                                          ; preds = %mainEntry, <null operand!>
  br label %if.then7

if.then7:                                         ; preds = %if.else, <null operand!>
  store i32 10, i32* %result, align 4
  store i32 5, i32* %temp, align 4
  br label %if.end

if.end:                                           ; preds = %if.then7
  br label %if.end13

if.end13:                                         ; preds = %if.end
  br label %while.cond

while.cond:                                       ; preds = %if.end30, %if.end13
  br label %while.body

while.body:                                       ; preds = %while.cond, <null operand!>
  br label %if.then19

if.then19:                                        ; preds = %while.body, <null operand!>
  %tmp_20 = load i32, i32* %temp, align 4
  %add22 = add nsw i32 %tmp_20, 10
  store i32 %add22, i32* %temp, align 4
  br label %if.end25

if.end25:                                         ; preds = %if.then19
  br label %if.else29

if.else29:                                        ; preds = %if.end25, <null operand!>
  br label %if.end30

if.end30:                                         ; preds = %if.else29
  br label %while.cond
}
