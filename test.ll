; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  br i32 %load, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %mainEntry
  %load1 = load i32, i32* %b, align 4
  br i32 %load1, label %if.then, label %if.else

if.then:                                          ; preds = %lor.lhs.false, %mainEntry
  %load2 = load i32, i32* %a, align 4
  %add = add nuw i32 %load2, 1
  store i32 %add, i32* %a, align 4
  br label %if.end

if.else:                                          ; preds = %lor.lhs.false
  %load3 = load i32, i32* %b, align 4
  %add4 = add nuw i32 %load3, 1
  store i32 %add4, i32* %b, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load5 = load i32, i32* %a, align 4
  %load6 = load i32, i32* %b, align 4
  %add7 = add nuw i32 %load5, %load6
  ret i32 %add7
}
