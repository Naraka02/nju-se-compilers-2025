; ModuleID = 'module'
source_filename = "module"

@global_c = global i32 0
@i = global i32 0

define i32 @main() {
mainEntry:
  store i32 15, i32* @global_c, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* @i, align 4
  %LT = icmp slt i32 %AccessLoad, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad1 = load i32, i32* @global_c, align 4
  %AccessLoad2 = load i32, i32* @i, align 4
  %Add = add i32 %AccessLoad1, %AccessLoad2
  store i32 %Add, i32* @global_c, align 4
  %AccessLoad3 = load i32, i32* @i, align 4
  %Add4 = add i32 %AccessLoad3, 1
  store i32 %Add4, i32* @i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad5 = load i32, i32* @global_c, align 4
  %GT = icmp sgt i32 %AccessLoad5, 20
  br i1 %GT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileMerge
  ret i32 1

IfFalse:                                          ; preds = %WhileMerge
  ret i32 2

IfMerge:                                          ; No predecessors!
  ret i32 2
}
