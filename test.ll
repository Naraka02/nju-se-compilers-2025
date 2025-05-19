; ModuleID = 'module'
source_filename = "module"

@g1 = global i32 3
@g2 = global i32 7
@g3 = global i32 11

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  %tmp_ = load i32, i32* @g1, align 4
  %mul = mul nsw i32 %tmp_, 2
  store i32 %mul, i32* %a, align 4
  %tmp_1 = load i32, i32* %a, align 4
  %tmp_2 = load i32, i32* @g2, align 4
  %rem = srem i32 %tmp_2, 4
  %add = add nsw i32 %tmp_1, %rem
  store i32 %add, i32* %a, align 4
  %tmp_3 = load i32, i32* %a, align 4
  %tmp_4 = load i32, i32* @g3, align 4
  %sub = sub nsw i32 %tmp_4, 8
  %mul5 = mul nsw i32 %tmp_3, %sub
  store i32 %mul5, i32* %a, align 4
  %tmp_6 = load i32, i32* %a, align 4
  %div = sdiv i32 %tmp_6, 3
  %tmp_7 = load i32, i32* @g2, align 4
  %add8 = add nsw i32 %div, %tmp_7
  %b = alloca i32, align 4
  store i32 %add8, i32* %b, align 4
  %c = alloca i32, align 4
  %tmp_9 = load i32, i32* %b, align 4
  %mul10 = mul nsw i32 %tmp_9, 4
  store i32 %mul10, i32* %c, align 4
  %tmp_11 = load i32, i32* %c, align 4
  %tmp_12 = load i32, i32* @g1, align 4
  %add13 = add nsw i32 %tmp_12, 15
  %sub14 = sub nsw i32 %tmp_11, %add13
  store i32 %sub14, i32* %c, align 4
  %d = alloca i32, align 4
  %tmp_15 = load i32, i32* @g2, align 4
  %add16 = add nsw i32 %tmp_15, 1
  %tmp_17 = load i32, i32* %c, align 4
  %rem18 = srem i32 %tmp_17, 6
  %mul19 = mul nsw i32 %add16, %rem18
  store i32 %mul19, i32* %d, align 4
  %tmp_20 = load i32, i32* %d, align 4
  %tmp_21 = load i32, i32* %b, align 4
  %tmp_22 = load i32, i32* @g3, align 4
  %mul23 = mul nsw i32 %tmp_22, 2
  %rem24 = srem i32 %tmp_21, %mul23
  %mul25 = mul nsw i32 %rem24, 2
  %add26 = add nsw i32 %tmp_20, %mul25
  store i32 %add26, i32* %d, align 4
  %tmp_27 = load i32, i32* %d, align 4
  %tmp_28 = load i32, i32* @g1, align 4
  %add29 = add nsw i32 %tmp_28, 1
  %div30 = sdiv i32 %tmp_27, %add29
  store i32 %div30, i32* %d, align 4
  %tmp_31 = load i32, i32* %a, align 4
  %tmp_32 = load i32, i32* %d, align 4
  %rem33 = srem i32 %tmp_32, 3
  %mul34 = mul nsw i32 %rem33, 2
  %mul35 = mul nsw i32 %tmp_31, %mul34
  %tmp_36 = load i32, i32* %c, align 4
  %mul37 = mul nsw i32 %mul35, %tmp_36
  %tmp_38 = load i32, i32* %b, align 4
  %tmp_39 = load i32, i32* @g2, align 4
  %mul40 = mul nsw i32 %tmp_39, 5
  %add41 = add nsw i32 %tmp_38, %mul40
  %sub42 = sub nsw i32 %mul37, %add41
  ret i32 %sub42
}
