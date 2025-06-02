; ModuleID = 'module'
source_filename = "module"

@global_c = global i32 0
@i = global i32 0

define i32 @main() {
mainEntry:
  store i32 15, i32* @global_c, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileMerge, %mainEntry
  br i1 true, label %WhileLoop, label %WhileMerge8

WhileLoop:                                        ; preds = %WhileCond
  br label %WhileCond1

WhileCond1:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad = load i32, i32* @i, align 4
  %LT = icmp slt i32 %AccessLoad, 2
  br i1 %LT, label %WhileLoop2, label %WhileMerge

WhileLoop2:                                       ; preds = %WhileCond1
  %AccessLoad3 = load i32, i32* @i, align 4
  %LT4 = icmp slt i32 %AccessLoad3, 10
  br i1 %LT4, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop2
  %AccessLoad5 = load i32, i32* @global_c, align 4
  %Add = add i32 %AccessLoad5, 1
  store i32 %Add, i32* @global_c, align 4
  %AccessLoad6 = load i32, i32* @i, align 4
  %Add7 = add i32 %AccessLoad6, 1
  store i32 %Add7, i32* @i, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop2
  br label %WhileMerge

IfMerge:                                          ; preds = %IfTrue
  br label %WhileCond1

WhileMerge:                                       ; preds = %IfFalse, %WhileCond1
  br label %WhileCond

WhileMerge8:                                      ; preds = %WhileCond
  ret i32 2
}
