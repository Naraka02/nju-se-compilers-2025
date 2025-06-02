; ModuleID = 'module'
source_filename = "module"

@MODE = global i32 2
@MAX_DEPTH = global i32 3
@STEP = global i32 1

define i32 @main() {
mainEntry:
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %depth = alloca i32, align 4
  store i32 0, i32* %depth, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  %AccessLoad = load i32, i32* %depth, align 4
  %LT = icmp slt i32 %AccessLoad, 3
  br i1 %LT, label %IfFalse, label %WhileMerge20

IfFalse:                                          ; preds = %WhileCond
  %level = alloca i32, align 4
  %AccessLoad7 = load i32, i32* %depth, align 4
  store i32 %AccessLoad7, i32* %level, align 4
  br label %WhileCond8

WhileCond8:                                       ; preds = %WhileLoop10, %IfFalse
  %AccessLoad9 = load i32, i32* %level, align 4
  %GT = icmp sgt i32 %AccessLoad9, 0
  br i1 %GT, label %WhileLoop10, label %WhileMerge

WhileLoop10:                                      ; preds = %WhileCond8
  %AccessLoad11 = load i32, i32* %result, align 4
  %AccessLoad12 = load i32, i32* @STEP, align 4
  %Add = add i32 %AccessLoad11, %AccessLoad12
  store i32 %Add, i32* %result, align 4
  %AccessLoad13 = load i32, i32* %level, align 4
  %Sub = sub i32 %AccessLoad13, 1
  store i32 %Sub, i32* %level, align 4
  br label %WhileCond8

WhileMerge:                                       ; preds = %WhileCond8
  %AccessLoad14 = load i32, i32* @STEP, align 4
  %Add15 = add i32 %AccessLoad14, 1
  store i32 %Add15, i32* @STEP, align 4
  %AccessLoad18 = load i32, i32* %depth, align 4
  %Add19 = add i32 %AccessLoad18, 1
  store i32 %Add19, i32* %depth, align 4
  br label %WhileCond

WhileMerge20:                                     ; preds = %WhileCond
  %AccessLoad21 = load i32, i32* %result, align 4
  ret i32 %AccessLoad21
}
