; ModuleID = 'module'
source_filename = "module"

@counter = global i32 0

define i32 @increment() {
incrementEntry:
  %load = load i32, i32* @counter, align 4
  %add = add nuw i32 %load, 1
  store i32 %add, i32* @counter, align 4
  %load1 = load i32, i32* @counter, align 4
  ret i32 %load1
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 3, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* %b, align 4
  %call_increment = call i32 @increment()
  %cond_ = icmp eq i32 %call_increment, 0
  br i1 %cond_, label %if.then, label %if.merge

if.then:                                          ; preds = %mainEntry
  %call_increment2 = call i32 @increment()
  ret i32 %call_increment2
  br label %if.merge

if.merge:                                         ; preds = %if.then, %mainEntry
  store i32 3, i32* @counter, align 4
  %load3 = load i32, i32* %a, align 4
  %load4 = load i32, i32* %b, align 4
  %call_increment5 = call i32 @increment()
  br i32 %call_increment5, label %if.then6, label %if.merge8

if.then6:                                         ; preds = %if.merge
  %call_increment7 = call i32 @increment()
  ret i32 %call_increment7
  br label %if.merge8

if.merge8:                                        ; preds = %if.then6, %if.merge
  store i32 6, i32* @counter, align 4
  %load9 = load i32, i32* %a, align 4
  %load10 = load i32, i32* %b, align 4
  %call_increment11 = call i32 @increment()
  %cond_12 = icmp eq i32 %call_increment11, 0
  br i1 %cond_12, label %if.then13, label %if.merge15

if.then13:                                        ; preds = %if.merge8
  %call_increment14 = call i32 @increment()
  ret i32 %call_increment14
  br label %if.merge15

if.merge15:                                       ; preds = %if.then13, %if.merge8
  store i32 9, i32* @counter, align 4
  %load16 = load i32, i32* %a, align 4
  %load17 = load i32, i32* %b, align 4
  %call_increment18 = call i32 @increment()
  br i32 %call_increment18, label %if.then19, label %if.merge21

if.then19:                                        ; preds = %if.merge15
  %call_increment20 = call i32 @increment()
  ret i32 %call_increment20
  br label %if.merge21

if.merge21:                                       ; preds = %if.then19, %if.merge15
  ret i32 0
}
