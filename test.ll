; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  br i32 %load, label %cond_true_, label %cond_false_

cond_true_:                                       ; preds = %mainEntry
  br label %and_rhs_
  %load1 = load i32, i32* %b, align 4
  br i32 %load1, label %cond_true_2, label %cond_false_3
  br label %if.true

cond_false_:                                      ; preds = %mainEntry
  br label %if.false

and_rhs_:                                         ; preds = %cond_true_

cond_true_2:                                      ; preds = %cond_true_

cond_false_3:                                     ; preds = %cond_true_
  br label %if.false

if.true:                                          ; preds = %cond_true_
  %load4 = load i32, i32* %a, align 4
  %add = add nuw i32 %load4, 1
  store i32 %add, i32* %a, align 4
  br label %if.exit

if.false:                                         ; preds = %cond_false_3, %cond_false_
  br label %if.exit

if.exit:                                          ; preds = %if.false, %if.true
  %load5 = load i32, i32* %a, align 4
  %load6 = load i32, i32* %b, align 4
  %add7 = add nuw i32 %load5, %load6
  ret i32 %add7
}
