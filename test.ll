; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %c = alloca i32, align 4
  store i32 0, i32* %c, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfTrue, %mainEntry
  %AccessLoad1 = load i32, i32* %a, align 4
  %GT = icmp sgt i32 %AccessLoad1, 0
  br i1 %GT, label %IfTrue, label %WhileMerge

IfTrue:                                           ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* %c, align 4
  %AccessLoad4 = load i32, i32* %a, align 4
  %Add = add i32 %AccessLoad3, %AccessLoad4
  store i32 %Add, i32* %c, align 4
  %AccessLoad8 = load i32, i32* %a, align 4
  %Sub9 = sub i32 %AccessLoad8, 1
  store i32 %Sub9, i32* %a, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad10 = load i32, i32* %c, align 4
  ret i32 %AccessLoad10
}
