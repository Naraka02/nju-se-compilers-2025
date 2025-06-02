; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 15, i32* %a, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge, %mainEntry
  %AccessLoad = load i32, i32* %a, align 4
  %GT = icmp sgt i32 %AccessLoad, 0
  br i1 %GT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* %a, align 4
  %Mod = srem i32 %AccessLoad1, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad2 = load i32, i32* %result, align 4
  %Add = add i32 %AccessLoad2, 1
  store i32 %Add, i32* %result, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %WhileLoop, %IfTrue
  %AccessLoad3 = load i32, i32* %a, align 4
  %Sub = sub i32 %AccessLoad3, 1
  store i32 %Sub, i32* %a, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad7 = load i32, i32* %result, align 4
  ret i32 %AccessLoad7
}
