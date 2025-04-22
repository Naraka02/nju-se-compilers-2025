; ModuleID = 'module'
source_filename = "module"

@a = global i32 5
@b = global i32 4
@c = global i32 3
@d = global i32 2

define i32 @main() {
mainEntry:
  %load = load i32, i32* @a, align 4
  %load1 = load i32, i32* @b, align 4
  %cmp = icmp sgt i32 %load, %load1
  %load2 = load i32, i32* @c, align 4
  %cmp3 = icmp sgt i1 %cmp, i32 %load2
  %load4 = load i32, i32* @d, align 4
  %cmp5 = icmp sgt i1 %cmp3, i32 %load4
  br i1 %cmp5, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  ret i32 0
  br label %if.end

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 1
}
