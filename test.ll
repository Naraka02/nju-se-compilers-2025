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
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  br i1 true, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br label %while.cond

while.end:                                        ; preds = %while.cond
  ret i32 0
}
