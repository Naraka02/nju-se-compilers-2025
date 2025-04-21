; ModuleID = 'module'
source_filename = "module"

@a = global i32 0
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

while.cond:                                       ; preds = %while.end4, %mainEntry
  %load = load i32, i32* %a, align 4
  %tobool = icmp ne i32 %load, 0
  %lnot = xor i1 %tobool, true
  %lnot1 = xor i1 %lnot, true
  br i1 %lnot1, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %while.cond2

while.end:                                        ; preds = %while.cond
  ret i32 0

while.cond2:                                      ; preds = %if.end, %while.body
  %load5 = load i32, i32* %b, align 4
  %cmp = icmp sgt i32 %load5, 0
  br i1 %cmp, label %while.body3, label %while.end4

while.body3:                                      ; preds = %while.cond2
  %load6 = load i32, i32* %c, align 4
  %cmp7 = icmp sgt i32 %load6, 0
  br i1 %cmp7, label %if.then, label %if.else

while.end4:                                       ; preds = %if.then, %while.cond2
  %load8 = load i32, i32* %a, align 4
  %add = add i32 %load8, 1
  store i32 %add, i32* %a, align 4
  br label %while.cond

if.then:                                          ; preds = %while.body3
  br label %while.end4
  br label %if.end

if.else:                                          ; preds = %while.body3
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br label %while.cond2
}
