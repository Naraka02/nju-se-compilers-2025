; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %kMax = alloca i32, align 4
  store i32 6, i32* %kMax, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end5, %mainEntry
  %load = load i32, i32* %i, align 4
  %load1 = load i32, i32* %kMax, align 4
  %cmp = icmp slt i32 %load, %load1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %j = alloca i32, align 4
  %load2 = load i32, i32* %i, align 4
  store i32 %load2, i32* %j, align 4
  br label %while.cond3

while.end:                                        ; preds = %while.cond
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %load27 = load i32, i32* %a, align 4
  %cmp28 = icmp ne i32 %load27, 0
  br i1 %cmp28, label %land.lhs.true, label %if.else25

while.cond3:                                      ; preds = %if.end14, %if.then12, %while.body
  %load6 = load i32, i32* %j, align 4
  %load7 = load i32, i32* %kMax, align 4
  %cmp8 = icmp slt i32 %load6, %load7
  br i1 %cmp8, label %while.body4, label %while.end5

while.body4:                                      ; preds = %while.cond3
  %load9 = load i32, i32* %j, align 4
  %load10 = load i32, i32* %kMax, align 4
  %sub = sub i32 %load10, 1
  %cmp11 = icmp eq i32 %load9, %sub
  br i1 %cmp11, label %if.then, label %if.else

while.end5:                                       ; preds = %if.then, %while.cond3
  %load22 = load i32, i32* %i, align 4
  %add23 = add i32 %load22, 1
  store i32 %add23, i32* %i, align 4
  br label %while.cond

if.then:                                          ; preds = %while.body4
  br label %while.end5
  br label %if.end

if.else:                                          ; preds = %while.body4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %load15 = load i32, i32* %j, align 4
  %rem = srem i32 %load15, 2
  %cmp16 = icmp eq i32 %rem, 0
  br i1 %cmp16, label %if.then12, label %if.else13

if.then12:                                        ; preds = %if.end
  %load17 = load i32, i32* %j, align 4
  %add = add i32 %load17, 1
  store i32 %add, i32* %j, align 4
  br label %while.cond3
  br label %if.end14

if.else13:                                        ; preds = %if.end
  br label %if.end14

if.end14:                                         ; preds = %if.else13, %if.then12
  %load18 = load i32, i32* %result, align 4
  %add19 = add i32 %load18, 1
  store i32 %add19, i32* %result, align 4
  %load20 = load i32, i32* %j, align 4
  %add21 = add i32 %load20, 1
  store i32 %add21, i32* %j, align 4
  br label %while.cond3

if.then24:                                        ; preds = %land.lhs.true
  ret i32 -65535
  br label %if.end26

if.else25:                                        ; preds = %land.lhs.true, %while.end
  br label %if.end26

if.end26:                                         ; preds = %if.else25, %if.then24
  %load31 = load i32, i32* %result, align 4
  ret i32 %load31

land.lhs.true:                                    ; preds = %while.end
  %load29 = load i32, i32* %b, align 4
  %cmp30 = icmp ne i32 %load29, 0
  br i1 %cmp30, label %if.then24, label %if.else25
}
