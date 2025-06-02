; ModuleID = 'module'
source_filename = "module"

@x = global i32 56
@y = global i32 98

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 56, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 98, i32* %b, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfTrue, %IfFalse, %mainEntry
  %AccessLoad2 = load i32, i32* %b, align 4
  %Neq = icmp ne i32 %AccessLoad2, 0
  br i1 %Neq, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad3 = load i32, i32* %a, align 4
  %AccessLoad4 = load i32, i32* %b, align 4
  %GT = icmp sgt i32 %AccessLoad3, %AccessLoad4
  br i1 %GT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad5 = load i32, i32* %a, align 4
  %AccessLoad6 = load i32, i32* %b, align 4
  %Sub = sub i32 %AccessLoad5, %AccessLoad6
  store i32 %Sub, i32* %a, align 4
  br label %WhileCond

IfFalse:                                          ; preds = %WhileLoop
  %AccessLoad7 = load i32, i32* %b, align 4
  %AccessLoad8 = load i32, i32* %a, align 4
  %Sub9 = sub i32 %AccessLoad7, %AccessLoad8
  store i32 %Sub9, i32* %b, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %result = alloca i32, align 4
  %AccessLoad10 = load i32, i32* %a, align 4
  store i32 %AccessLoad10, i32* %result, align 4
  %AccessLoad11 = load i32, i32* %result, align 4
  ret i32 %AccessLoad11
}
