; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  store i32 10, i32* %i, align 4
  br label %if.end

if.then:                                          ; No predecessors!
  br i1 true, label %while.body, label %while.end

while.cond:                                       ; No predecessors!

while.body:                                       ; preds = %if.then

while.end:                                        ; preds = %if.then
  store i32 20, i32* %i, align 4
  %0 = load i32, i32* %i, align 4
  ret i32 %0

if.else:                                          ; No predecessors!

if.end:                                           ; preds = %mainEntry
}
