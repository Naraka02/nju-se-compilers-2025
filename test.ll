; ModuleID = 'module'
source_filename = "module"

@counter = global i32 0

define i32 @increment() {
incrementEntry:
  %load = load i32, i32* @counter, align 4
  %add = add i32 %load, 1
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
  %cmp = icmp sgt i32 %load, %load1
  br i1 %cmp, label %if.then, label %lor.lhs.false

if.then:                                          ; preds = %lor.lhs.false, %mainEntry
  %call_increment2 = call i32 @increment()
  ret i32 %call_increment2
  br label %if.end

if.else:                                          ; preds = %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store i32 3, i32* @counter, align 4
  %load6 = load i32, i32* %a, align 4
  %load7 = load i32, i32* %b, align 4
  %cmp8 = icmp sgt i32 %load6, %load7
  br i1 %cmp8, label %land.lhs.true, label %if.else4

lor.lhs.false:                                    ; preds = %mainEntry
  %call_increment = call i32 @increment()
  %not = icmp eq i32 %call_increment, 0
  br i1 %not, label %if.then, label %if.else

if.then3:                                         ; preds = %land.lhs.true
  %call_increment10 = call i32 @increment()
  ret i32 %call_increment10
  br label %if.end5

if.else4:                                         ; preds = %land.lhs.true, %if.end
  br label %if.end5

if.end5:                                          ; preds = %if.else4, %if.then3
  store i32 6, i32* @counter, align 4
  %load14 = load i32, i32* %a, align 4
  %load15 = load i32, i32* %b, align 4
  %cmp16 = icmp slt i32 %load14, %load15
  br i1 %cmp16, label %land.lhs.true17, label %if.else12

land.lhs.true:                                    ; preds = %if.end
  %call_increment9 = call i32 @increment()
  %tobool = icmp ne i32 %call_increment9, 0
  br i1 %tobool, label %if.then3, label %if.else4

if.then11:                                        ; preds = %land.lhs.true17
  %call_increment20 = call i32 @increment()
  ret i32 %call_increment20
  br label %if.end13

if.else12:                                        ; preds = %land.lhs.true17, %if.end5
  br label %if.end13

if.end13:                                         ; preds = %if.else12, %if.then11
  store i32 9, i32* @counter, align 4
  %load24 = load i32, i32* %a, align 4
  %load25 = load i32, i32* %b, align 4
  %cmp26 = icmp sgt i32 %load24, %load25
  br i1 %cmp26, label %if.then21, label %lor.lhs.false27

land.lhs.true17:                                  ; preds = %if.end5
  %call_increment18 = call i32 @increment()
  %not19 = icmp eq i32 %call_increment18, 0
  br i1 %not19, label %if.then11, label %if.else12

if.then21:                                        ; preds = %lor.lhs.false27, %if.end13
  %call_increment30 = call i32 @increment()
  ret i32 %call_increment30
  br label %if.end23

if.else22:                                        ; preds = %lor.lhs.false27
  br label %if.end23

if.end23:                                         ; preds = %if.else22, %if.then21
  ret i32 0

lor.lhs.false27:                                  ; preds = %if.end13
  %call_increment28 = call i32 @increment()
  %tobool29 = icmp ne i32 %call_increment28, 0
  br i1 %tobool29, label %if.then21, label %if.else22
}
