; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 20, i32* %b, align 4
  %load = load i32, i32* %a, align 4
  %load1 = load i32, i32* %b, align 4
  %cond_ = icmp sgt i32 %load, %load1

cond_true_:                                       ; No predecessors!
  br label %if.true

cond_false_:                                      ; No predecessors!
  br label %if.false
  %load2 = load i32, i32* %a, align 4
  %load3 = load i32, i32* %b, align 4
  %add = add nuw i32 %load2, %load3
  ret i32 %add
}
