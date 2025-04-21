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
  br label %while.cond

while.cond:                                       ; preds = %if.end, %mainEntry
  %load = load i32, i32* %a, align 4
  %tobool = icmp ne i32 %load, 0
  br i1 %tobool, label %land.lhs.true, label %lor.lhs.false

while.body:                                       ; preds = %lor.lhs.false, %land.lhs.true
  %load5 = load i32, i32* %a, align 4
  %cmp = icmp sgt i32 %load5, 0
  br i1 %cmp, label %if.then, label %if.else

while.end:                                        ; preds = %if.then, %lor.lhs.false
  ret i32 0

land.lhs.true:                                    ; preds = %while.cond
  %load1 = load i32, i32* %b, align 4
  %tobool2 = icmp ne i32 %load1, 0
  br i1 %tobool2, label %while.body, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %while.cond
  %load3 = load i32, i32* %c, align 4
  %tobool4 = icmp ne i32 %load3, 0
  br i1 %tobool4, label %while.body, label %while.end

if.then:                                          ; preds = %while.body
  br label %while.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %unreachable
  %load6 = load i32, i32* %a, align 4
  %add = add i32 %load6, 1
  store i32 %add, i32* %a, align 4
  br label %while.cond
}
