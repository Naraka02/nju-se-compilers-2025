; ModuleID = 'module'
source_filename = "module"

@global_c = global i32 0
@i = global i32 0

define i32 @main() {
mainEntry:
  store i32 15, i32* @global_c, align 4
  br label %WhileLoop

WhileLoop:                                        ; preds = %mainEntry, %IfTrue
  %AccessLoad = load i32, i32* @i, align 4
  %LT = icmp slt i32 %AccessLoad, 10
  br i1 %LT, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop
  %AccessLoad1 = load i32, i32* @global_c, align 4
  %Add = add i32 %AccessLoad1, 1
  store i32 %Add, i32* @global_c, align 4
  %AccessLoad2 = load i32, i32* @i, align 4
  %Add3 = add i32 %AccessLoad2, 1
  store i32 %Add3, i32* @i, align 4
  br label %WhileLoop

IfFalse:                                          ; preds = %WhileLoop
  ret i32 2
}
