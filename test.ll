; ModuleID = 'module'
source_filename = "module"

@global_c = global i32 0

define i32 @main() {
mainEntry:
  store i32 15, i32* @global_c, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_1 = load i32, i32* @global_c, align 4
  %tmp_2 = load i32, i32* %i, align 4
  %add = add nsw i32 %tmp_1, %tmp_2
  store i32 %add, i32* @global_c, align 4
  %tmp_3 = load i32, i32* %i, align 4
  %add4 = add nsw i32 %tmp_3, 1
  store i32 %add4, i32* %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_5 = load i32, i32* @global_c, align 4
  %cmp6 = icmp sgt i32 %tmp_5, 20
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %while.end
  ret i32 1

if.else:                                          ; preds = %while.end
  ret i32 0

if.end:                                           ; No predecessors!
  ret i32 0
  %tmp_7 = load i32, i32* @global_c, align 4
  %cmp8 = icmp sgt i32 %tmp_7, 20
  br i1 %cmp8, label %if.then9, label %if.else10

if.then9:                                         ; preds = %if.end
  ret i32 1

if.else10:                                        ; preds = %if.end
  ret i32 0

if.end11:                                         ; No predecessors!
}
