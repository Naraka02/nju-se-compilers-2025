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
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_63 = load i32, i32* %i, align 4
  %cmp = icmp slt i32 %tmp_63, 5
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %tmp_128 = load i32, i32* %count, align 4
  %add = add nsw i32 %tmp_128, 20
  %add131 = add nsw i32 %add, 20
  %add133 = add nsw i32 %add131, 20
  %add135 = add nsw i32 %add133, 20
  %add137 = add nsw i32 %add135, 20
  %add139 = add nsw i32 %add137, 20
  %add141 = add nsw i32 %add139, 20
  %add143 = add nsw i32 %add141, 20
  %add145 = add nsw i32 %add143, 20
  store i32 %add145, i32* %count, align 4
  %tmp_146 = load i32, i32* %count, align 4
  %add148 = add nsw i32 %tmp_146, 20
  %add150 = add nsw i32 %add148, 20
  %add152 = add nsw i32 %add150, 20
  %add154 = add nsw i32 %add152, 20
  %add156 = add nsw i32 %add154, 20
  %add158 = add nsw i32 %add156, 20
  %add160 = add nsw i32 %add158, 20
  %add162 = add nsw i32 %add160, 20
  %add164 = add nsw i32 %add162, 20
  %add166 = add nsw i32 %add164, 20
  store i32 %add166, i32* %count, align 4
  %tmp_167 = load i32, i32* %count, align 4
  %add169 = add nsw i32 %tmp_167, 20
  %add171 = add nsw i32 %add169, 20
  %add173 = add nsw i32 %add171, 20
  %add175 = add nsw i32 %add173, 20
  %add177 = add nsw i32 %add175, 20
  %add179 = add nsw i32 %add177, 20
  %add181 = add nsw i32 %add179, 20
  %add183 = add nsw i32 %add181, 20
  %add185 = add nsw i32 %add183, 20
  %add187 = add nsw i32 %add185, 20
  store i32 %add187, i32* %count, align 4
  %tmp_188 = load i32, i32* %count, align 4
  %add190 = add nsw i32 %tmp_188, 20
  %add192 = add nsw i32 %add190, 20
  %add194 = add nsw i32 %add192, 20
  store i32 %add194, i32* %count, align 4
  %tmp_195 = load i32, i32* %i, align 4
  %add196 = add nsw i32 %tmp_195, 1
  store i32 %add196, i32* %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_197 = load i32, i32* %count, align 4
  ret i32 %tmp_197
}
