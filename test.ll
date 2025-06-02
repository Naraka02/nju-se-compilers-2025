; ModuleID = 'module'
source_filename = "module"

@global_c = global i32 0
@i = global i32 0

define i32 @main() {
mainEntry:
  store i32 15, i32* @global_c, align 4
  br label %WhileLoop2

WhileLoop2:                                       ; preds = %WhileLoop2, %IfTrue, %mainEntry
  %AccessLoad = load i32, i32* @i, align 4
  %LT = icmp slt i32 %AccessLoad, 10
  br i1 %LT, label %IfTrue, label %WhileLoop2

IfTrue:                                           ; preds = %WhileLoop2
  %AccessLoad3 = load i32, i32* @global_c, align 4
  %Add = add i32 %AccessLoad3, 1
  store i32 %Add, i32* @global_c, align 4
  %AccessLoad4 = load i32, i32* @i, align 4
  %Add5 = add i32 %AccessLoad4, 1
  store i32 %Add5, i32* @i, align 4
  br label %WhileLoop2
}
