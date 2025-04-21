; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* %b, align 4
  %cond_ = icmp slt i32 %load, %load1
  br i1 %cond_, label %if.true, label %placeholder
  br label %if.false

if.true:                                          ; preds = %mainEntry
  %load2 = load i32, i32* %a, align 4
  %add = add nuw i32 %load2, 1
  store i32 %add, i32* %a, align 4
  br label %if.exit

if.false:                                         ; preds = %mainEntry
  %load3 = load i32, i32* %b, align 4
  %add4 = add nuw i32 %load3, 1
  store i32 %add4, i32* %b, align 4
  br label %if.exit

if.exit:                                          ; preds = %if.false, %if.true
  %load5 = load i32, i32* %a, align 4
  %load6 = load i32, i32* %b, align 4
  %add7 = add nuw i32 %load5, %load6
  ret i32 %add7
}
