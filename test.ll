; ModuleID = 'module'
source_filename = "module"

@a = external global i32
@b = global i32 10
@d = global i32 34

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 3, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 2, i32* %c, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.end3, %mainEntry
  %load = load i32, i32* %a, align 4
  %tobool = icmp ne i32 %load, 0
  br i1 %tobool, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %while.cond1

while.end:                                        ; preds = %while.cond
  ret i32 0

while.cond1:                                      ; preds = %if.end, %while.body
  %load4 = load i32, i32* %b, align 4
  %cmp = icmp sgt i32 %load4, 0
  br i1 %cmp, label %while.body2, label %while.end3

while.body2:                                      ; preds = %while.cond1
  %load5 = load i32, i32* %c, align 4
  %cmp6 = icmp sgt i32 %load5, 0
  br i1 %cmp6, label %if.then, label %if.else

while.end3:                                       ; preds = %if.then, %while.cond1
  %load7 = load i32, i32* %a, align 4
  %add = add i32 %load7, 1
  store i32 %add, i32* %a, align 4
  br label %while.cond

if.then:                                          ; preds = %while.body2
  br label %while.end3
  br label %if.end

if.else:                                          ; preds = %while.body2
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond1
}
