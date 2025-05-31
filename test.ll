; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %FLAG_A = alloca i32, align 4
  store i32 0, i32* %FLAG_A, align 4
  %FLAG_B = alloca i32, align 4
  store i32 5, i32* %FLAG_B, align 4
  %FLAG_C = alloca i32, align 4
  store i32 10, i32* %FLAG_C, align 4
  %LOOP_COUNT = alloca i32, align 4
  store i32 3, i32* %LOOP_COUNT, align 4
  %result = alloca i32, align 4
  store i32 5, i32* %result, align 4
  %counter = alloca i32, align 4
  store i32 0, i32* %counter, align 4
  %temp = alloca i32, align 4
  store i32 0, i32* %temp, align 4
  br label %if.else

while.body:                                       ; preds = %while.cond
  br label %if.then19

if.then19:                                        ; preds = %while.body
  %tmp_20 = load i32, i32* %temp, align 4
  %add22 = add nsw i32 %tmp_20, 10
  store i32 %add22, i32* %temp, align 4
  br label %if.end25

if.end25:                                         ; preds = %if.else23, %if.then19
  br label %if.else29

if.else29:                                        ; preds = %if.end25
  br label %if.end30

if.end30:                                         ; preds = %if.else29, %if.then26
  %tmp_31 = load i32, i32* %counter, align 4
  %add32 = add nsw i32 %tmp_31, 1
  store i32 %add32, i32* %counter, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %unused_var = alloca i32, align 4
  store i32 10, i32* %unused_var, align 4
  %tmp_36 = load i32, i32* %result, align 4
  %tmp_37 = load i32, i32* %temp, align 4
  %add38 = add nsw i32 %tmp_36, %tmp_37
  %add40 = add nsw i32 %add38, 3
  ret i32 %add40
}
