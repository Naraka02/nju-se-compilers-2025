; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfTrue, %mainEntry
  %AccessLoad = load i32, i32* %a, align 4
  %GT = icmp sgt i32 %AccessLoad, 0
  br i1 %GT, label %IfTrue, label %WhileMerge

IfTrue:                                           ; preds = %WhileCond
  store i32 12, i32* %a, align 4
  store i32 -1, i32* %a, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* %a, align 4
  ret i32 %AccessLoad3
}
