; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 3, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 2, i32* %c, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* %b, align 4
  %cond_ = icmp sgt i32 %load, %load1
  %load2 = load i32, i32* %c, align 4
  %cond_3 = icmp sgt i1 %cond_, i32 %load2
  br i1 %cond_3, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  ret i32 1
  br label %if.end

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
}
