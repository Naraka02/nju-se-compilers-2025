; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %IfFalse20

IfFalse20:                                        ; preds = %IfFalse20, %mainEntry
  br label %IfFalse20
}
