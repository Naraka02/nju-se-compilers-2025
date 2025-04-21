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
  %tobool = icmp ne i32 %load, 0
  br i1 %tobool, label %land.lhs.true, label %lor.lhs.false

if.then:                                          ; preds = %lor.lhs.false, %land.lhs.true
  ret i32 1
  br label %if.end

if.else:                                          ; preds = %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 0

land.lhs.true:                                    ; preds = %mainEntry
  %load1 = load i32, i32* %b, align 4
  %tobool2 = icmp ne i32 %load1, 0
  br i1 %tobool2, label %if.then, label %lor.lhs.false

lor.lhs.false:                                    ; preds = %land.lhs.true, %mainEntry
  %load3 = load i32, i32* %c, align 4
  %tobool4 = icmp ne i32 %load3, 0
  br i1 %tobool4, label %if.then, label %if.else
}
