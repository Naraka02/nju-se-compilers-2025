; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  br i32 %load, label %if.true, label %if.false
  %load1 = load i32, i32* %b, align 4
  br i32 %load1, label %placeholder, label %if.false

and_rhs_:                                         ; No predecessors!

if.true:                                          ; preds = %mainEntry
  %load2 = load i32, i32* %a, align 4
  %add = add nuw i32 %load2, 1
  store i32 %add, i32* %a, align 4
  br label %if.exit

if.false:                                         ; preds = %mainEntry, %mainEntry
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
