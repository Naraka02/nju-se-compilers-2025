; ModuleID = 'module'
source_filename = "module"

@a = global i32 0
@count = global i32 0

define i32 @main() {
mainEntry:
  br label %while.cond

while.cond:                                       ; preds = %if.end, %mainEntry
  %load = load i32, i32* @a, align 4
  %cond_ = icmp sle i32 %load, 0
  br i1 %cond_, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %load1 = load i32, i32* @a, align 4
  %sub = sub nuw i32 %load1, 1
  store i32 %sub, i32* @a, align 4
  %load2 = load i32, i32* @count, align 4
  %add = add nuw i32 %load2, 1
  store i32 %add, i32* @count, align 4
  %load3 = load i32, i32* @a, align 4
  %cond_4 = icmp slt i32 %load3, -20
  br i1 %cond_4, label %if.then, label %if.else

while.end:                                        ; preds = %if.then, %while.cond
  %load5 = load i32, i32* @count, align 4
  ret i32 %load5

if.then:                                          ; preds = %while.body
  br label %while.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %unreachable
  br label %while.cond
}
