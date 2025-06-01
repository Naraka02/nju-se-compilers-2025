; ModuleID = 'module'
source_filename = "module"

@c1 = global i32 3
@c2 = global i32 4

define i32 @main() {
mainEntry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %count = alloca i32, align 4
  store i32 20, i32* %count, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfFalse, %mainEntry
  %AccessLoad = load i32, i32* %count, align 4
  %GT = icmp sgt i32 %AccessLoad, 0
  br i1 %GT, label %IfFalse, label %WhileMerge

IfFalse:                                          ; preds = %WhileCond
  %AccessLoad6 = load i32, i32* %sum, align 4
  %Sub = sub i32 %AccessLoad6, 12
  store i32 %Sub, i32* %sum, align 4
  %0 = load i32, i32* %count, align 4
  %1 = sub i32 %0, 1
  store i32 %1, i32* %count, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad10 = load i32, i32* %sum, align 4
  ret i32 %AccessLoad10
}
