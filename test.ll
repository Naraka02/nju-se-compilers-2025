; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br i1 false, label %if.then, label %if.else

if.then:                                          ; preds = %mainEntry
  ret i32 1

if.else:                                          ; preds = %mainEntry
  br label %if.end

if.end:                                           ; preds = %if.else
  ret i32 0
}
