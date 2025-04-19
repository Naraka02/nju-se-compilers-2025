; ModuleID = 'module'
source_filename = "module"

@count = global i32 0
@n = global i32 3

define void @hanoi(i32 %0, i32 %1, i32 %2, i32 %3) {
hanoiEntry:
  %n = alloca i32, align 4
  store i32 %0, i32* %n, align 4
  %source = alloca i32, align 4
  store i32 %1, i32* %source, align 4
  %target = alloca i32, align 4
  store i32 %2, i32* %target, align 4
  %auxiliary = alloca i32, align 4
  store i32 %3, i32* %auxiliary, align 4
  %load = load i32, i32* %n, align 4
  br i32 1, label %if_true_, label %if_next_

if_true_:                                         ; preds = %hanoiEntry
  br label %if_next_

if_next_:                                         ; preds = %if_true_, %hanoiEntry
  ret void
}

define i32 @main() {
mainEntry:
  %load = load i32, i32* @count, align 4
  ret i32 %load
}
