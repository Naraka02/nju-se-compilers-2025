; ModuleID = 'module'
source_filename = "module"

define i32 @func() {
funcEntry:
  br i1 false, label %if.then, label %if.else

if.then:                                          ; preds = %funcEntry
  ret i32 1

if.else:                                          ; preds = %funcEntry
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
