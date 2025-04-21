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
  %cond_ = icmp sgt i32 %load, %load1
  br i1 %cond_, label %cond_true_, label %cond_false_

cond_true_:                                       ; preds = %mainEntry
  br label %if.true

cond_false_:                                      ; preds = %mainEntry
  br label %if.false

if.true:                                          ; preds = %cond_true_
  %load2 = load i32, i32* %a, align 4
  %add = add nuw i32 %load2, 1
  store i32 %add, i32* %a, align 4
  br label %if.exit

if.false:                                         ; preds = %cond_false_
  br label %if.exit

if.exit:                                          ; preds = %if.false, %if.true
  %load3 = load i32, i32* %a, align 4
  %load4 = load i32, i32* %b, align 4
  %add5 = add nuw i32 %load3, %load4
  ret i32 %add5
}
