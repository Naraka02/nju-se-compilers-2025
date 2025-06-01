; ModuleID = 'module'
source_filename = "module"

@z1 = global i32 10
@z2 = global i32 10
@z3 = global i32 10
@z4 = global i32 10
@z5 = global i32 10
@z6 = global i32 10
@z7 = global i32 10
@z8 = global i32 10
@z9 = global i32 10
@z10 = global i32 10
@z11 = global i32 10
@z12 = global i32 10
@z13 = global i32 10
@z14 = global i32 10
@z15 = global i32 10
@z16 = global i32 10
@z17 = global i32 10
@z18 = global i32 10
@z19 = global i32 10
@z20 = global i32 10
@z21 = global i32 10
@z22 = global i32 10
@z23 = global i32 10
@z24 = global i32 10
@z25 = global i32 10
@z26 = global i32 10
@z27 = global i32 10
@z28 = global i32 10
@z29 = global i32 10
@z30 = global i32 10
@z31 = global i32 10
@z32 = global i32 10

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad63 = load i32, i32* %i, align 4
  %LT = icmp slt i32 %AccessLoad63, 5
  br i1 %LT, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %AccessLoad128 = load i32, i32* %count, align 4
  %Add = add i32 %AccessLoad128, 20
  %Add131 = add i32 %Add, 20
  %Add133 = add i32 %Add131, 20
  %Add135 = add i32 %Add133, 20
  %Add137 = add i32 %Add135, 20
  %Add139 = add i32 %Add137, 20
  %Add141 = add i32 %Add139, 20
  %Add143 = add i32 %Add141, 20
  %Add145 = add i32 %Add143, 20
  store i32 %Add145, i32* %count, align 4
  %AccessLoad146 = load i32, i32* %count, align 4
  %Add148 = add i32 %AccessLoad146, 20
  %Add150 = add i32 %Add148, 20
  %Add152 = add i32 %Add150, 20
  %Add154 = add i32 %Add152, 20
  %Add156 = add i32 %Add154, 20
  %Add158 = add i32 %Add156, 20
  %Add160 = add i32 %Add158, 20
  %Add162 = add i32 %Add160, 20
  %Add164 = add i32 %Add162, 20
  %Add166 = add i32 %Add164, 20
  store i32 %Add166, i32* %count, align 4
  %AccessLoad167 = load i32, i32* %count, align 4
  %Add169 = add i32 %AccessLoad167, 20
  %Add171 = add i32 %Add169, 20
  %Add173 = add i32 %Add171, 20
  %Add175 = add i32 %Add173, 20
  %Add177 = add i32 %Add175, 20
  %Add179 = add i32 %Add177, 20
  %Add181 = add i32 %Add179, 20
  %Add183 = add i32 %Add181, 20
  %Add185 = add i32 %Add183, 20
  %Add187 = add i32 %Add185, 20
  store i32 %Add187, i32* %count, align 4
  %AccessLoad188 = load i32, i32* %count, align 4
  %Add190 = add i32 %AccessLoad188, 20
  %Add192 = add i32 %Add190, 20
  %Add194 = add i32 %Add192, 20
  store i32 %Add194, i32* %count, align 4
  %AccessLoad195 = load i32, i32* %i, align 4
  %Add196 = add i32 %AccessLoad195, 1
  store i32 %Add196, i32* %i, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %AccessLoad197 = load i32, i32* %count, align 4
  ret i32 %AccessLoad197
}
