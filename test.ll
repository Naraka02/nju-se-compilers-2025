; ModuleID = 'module'
source_filename = "module"

@a = global i32 5
@b = global i32 4
@c = global i32 3
@d = global i32 2

define i32 @main() {
mainEntry:
  %0 = load i32, i32* @a, align 4
  %tobool = icmp ne i32 %0, 0
  %lnot = xor i1 %tobool, true
  %lnot1 = xor i1 %lnot, true
  br i1 %lnot1, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  %1 = load i32, i32* @b, align 4
  %tobool5 = icmp ne i32 %1, 0
  br i1 %tobool5, label %if.then2, label %if.else3

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else, %if.end4
  ret i32 1

if.then2:                                         ; preds = %if.then
  ret i32 0
  br label %if.end4

if.else3:                                         ; preds = %if.then
  ret i32 1
  br label %if.end4

if.end4:                                          ; preds = %if.else3, %if.then2
  ret i32 0
  br label %if.end
}
