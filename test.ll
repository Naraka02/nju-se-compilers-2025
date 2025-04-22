; ModuleID = 'module'
source_filename = "module"

@a = global i32 5
@b = global i32 4
@c = global i32 3
@d = global i32 2

define i32 @main() {
mainEntry:
  %load = load i32, i32* @a, align 4
  %tobool = icmp ne i32 %load, 0
  %lnot = xor i1 %tobool, true
  %lnot1 = xor i1 %lnot, true
  br i1 %lnot1, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  ret i32 0
  br label %if.end

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  ret i32 1
}
