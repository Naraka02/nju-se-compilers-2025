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
  %conv = zext i1 %cmp to i32
  %cmp3 = icmp sgt i32 %conv, %load2
  %load4 = load i32, i32* @d, align 4
  %conv5 = zext i1 %cmp3 to i32
  %cmp6 = icmp sgt i32 %conv5, %load4
  br i1 %cmp6, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  ret i32 0
  br label %if.end

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 1
}
