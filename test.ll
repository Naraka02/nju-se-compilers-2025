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
}
