; ModuleID = 'module'
source_filename = "module"

@i = global i32 0
@max = global i32 0
@count = global i32 0

define i32 @main() {
mainEntry:
  store i32 0, i32* @i, align 4
  store i32 5, i32* @max, align 4
  store i32 0, i32* @count, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad = load i32, i32* @i, align 4
  %AccessLoad1 = load i32, i32* @max, align 4
  %LT = icmp slt i32 %AccessLoad, %AccessLoad1
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad2 = load i32, i32* @count, align 4
  %Add = add i32 %AccessLoad2, 10
  %Add5 = add i32 %Add, 10
  %Add7 = add i32 %Add5, 10
  %Add9 = add i32 %Add7, 10
  %Add11 = add i32 %Add9, 10
  %Add13 = add i32 %Add11, 10
  %Add15 = add i32 %Add13, 10
  %Add17 = add i32 %Add15, 10
  %Add19 = add i32 %Add17, 10
  store i32 %Add19, i32* @count, align 4
  %AccessLoad20 = load i32, i32* @count, align 4
  %Add22 = add i32 %AccessLoad20, 10
  %Add24 = add i32 %Add22, 10
  %Add26 = add i32 %Add24, 10
  %Add28 = add i32 %Add26, 10
  %Add30 = add i32 %Add28, 10
  %Add32 = add i32 %Add30, 10
  %Add34 = add i32 %Add32, 10
  %Add36 = add i32 %Add34, 10
  %Add38 = add i32 %Add36, 10
  %Add40 = add i32 %Add38, 10
  store i32 %Add40, i32* @count, align 4
  %AccessLoad41 = load i32, i32* @count, align 4
  %Add43 = add i32 %AccessLoad41, 10
  %Add45 = add i32 %Add43, 10
  %Add47 = add i32 %Add45, 10
  %Add49 = add i32 %Add47, 10
  %Add51 = add i32 %Add49, 10
  %Add53 = add i32 %Add51, 10
  %Add55 = add i32 %Add53, 10
  %Add57 = add i32 %Add55, 10
  %Add59 = add i32 %Add57, 10
  %Add61 = add i32 %Add59, 10
  store i32 %Add61, i32* @count, align 4
  %AccessLoad62 = load i32, i32* @count, align 4
  %Add64 = add i32 %AccessLoad62, 10
  %Add66 = add i32 %Add64, 10
  %Add68 = add i32 %Add66, 10
  store i32 %Add68, i32* @count, align 4
  %AccessLoad69 = load i32, i32* @i, align 4
  %Add70 = add i32 %AccessLoad69, 1
  store i32 %Add70, i32* @i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad71 = load i32, i32* @count, align 4
  %AccessLoad72 = load i32, i32* @i, align 4
  %Mod = srem i32 %AccessLoad71, %AccessLoad72
  %tobool = icmp ne i32 %Mod, 0
  br i1 %tobool, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileMerge
  %AccessLoad73 = load i32, i32* @count, align 4
  %Add74 = add i32 %AccessLoad73, 1
  store i32 %Add74, i32* @count, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileMerge
  %AccessLoad75 = load i32, i32* @count, align 4
  %Sub = sub i32 %AccessLoad75, 1
  store i32 %Sub, i32* @count, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad76 = load i32, i32* @count, align 4
  ret i32 %AccessLoad76
}
