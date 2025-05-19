; ModuleID = 'module'
source_filename = "module"

@g1 = global i32 3
@g2 = global i32 7
@g3 = global i32 11

define i32 @main() {
mainEntry:
  %s0 = alloca i32, align 4
  %s1 = alloca i32, align 4
  %s2 = alloca i32, align 4
  %s3 = alloca i32, align 4
  %s4 = alloca i32, align 4
  %s5 = alloca i32, align 4
  %s6 = alloca i32, align 4
  %t4 = alloca i32, align 4
  %tmp_ = load i32, i32* @g1, align 4
  %mul = mul nsw i32 %tmp_, 2
  store i32 %mul, i32* %s0, align 4
  %tmp_1 = load i32, i32* %s0, align 4
  %tmp_2 = load i32, i32* @g2, align 4
  %rem = srem i32 %tmp_2, 4
  %add = add nsw i32 %tmp_1, %rem
  store i32 %add, i32* %s0, align 4
  %tmp_3 = load i32, i32* %s0, align 4
  %tmp_4 = load i32, i32* @g3, align 4
  %sub = sub nsw i32 %tmp_4, 8
  %mul5 = mul nsw i32 %tmp_3, %sub
  store i32 %mul5, i32* %s2, align 4
  %tmp_6 = load i32, i32* %s2, align 4
  %div = sdiv i32 %tmp_6, 3
  store i32 %div, i32* %s1, align 4
  %tmp_7 = load i32, i32* %s1, align 4
  %tmp_8 = load i32, i32* @g2, align 4
  %add9 = add nsw i32 %tmp_7, %tmp_8
  store i32 %add9, i32* %s0, align 4
  %tmp_10 = load i32, i32* %s0, align 4
  %mul11 = mul nsw i32 %tmp_10, 4
  store i32 %mul11, i32* %s3, align 4
  %tmp_12 = load i32, i32* %s3, align 4
  %tmp_13 = load i32, i32* @g1, align 4
  %add14 = add nsw i32 %tmp_13, 15
  %sub15 = sub nsw i32 %tmp_12, %add14
  store i32 %sub15, i32* %s1, align 4
  %tmp_16 = load i32, i32* %s1, align 4
  store i32 %tmp_16, i32* %s0, align 4
  %tmp_17 = load i32, i32* @g2, align 4
  %add18 = add nsw i32 %tmp_17, 1
  store i32 %add18, i32* %s3, align 4
  %tmp_19 = load i32, i32* %s0, align 4
  %rem20 = srem i32 %tmp_19, 6
  store i32 %rem20, i32* %s4, align 4
  %tmp_21 = load i32, i32* %s3, align 4
  %tmp_22 = load i32, i32* %s4, align 4
  %mul23 = mul nsw i32 %tmp_21, %tmp_22
  store i32 %mul23, i32* %s4, align 4
  %tmp_24 = load i32, i32* %s0, align 4
  %tmp_25 = load i32, i32* @g3, align 4
  %mul26 = mul nsw i32 %tmp_25, 2
  %rem27 = srem i32 %tmp_24, %mul26
  %mul28 = mul nsw i32 %rem27, 2
  store i32 %mul28, i32* %s3, align 4
  %tmp_29 = load i32, i32* %s3, align 4
  %tmp_30 = load i32, i32* %s4, align 4
  %add31 = add nsw i32 %tmp_29, %tmp_30
  store i32 %add31, i32* %s3, align 4
  %tmp_32 = load i32, i32* %s3, align 4
  %tmp_33 = load i32, i32* @g1, align 4
  %add34 = add nsw i32 %tmp_33, 1
  %div35 = sdiv i32 %tmp_32, %add34
  store i32 %div35, i32* %s6, align 4
  %tmp_36 = load i32, i32* %s6, align 4
  %rem37 = srem i32 %tmp_36, 3
  %mul38 = mul nsw i32 %rem37, 2
  store i32 %mul38, i32* %t4, align 4
  %tmp_39 = load i32, i32* %s6, align 4
  %tmp_40 = load i32, i32* %t4, align 4
  %mul41 = mul nsw i32 %tmp_39, %tmp_40
  store i32 %mul41, i32* %s1, align 4
  %tmp_42 = load i32, i32* %s1, align 4
  %tmp_43 = load i32, i32* %s0, align 4
  %mul44 = mul nsw i32 %tmp_42, %tmp_43
  store i32 %mul44, i32* %s0, align 4
  %tmp_45 = load i32, i32* %s2, align 4
  %tmp_46 = load i32, i32* @g2, align 4
  %mul47 = mul nsw i32 %tmp_46, 5
  %add48 = add nsw i32 %tmp_45, %mul47
  store i32 %add48, i32* %s2, align 4
  %tmp_49 = load i32, i32* %s0, align 4
  %tmp_50 = load i32, i32* %s2, align 4
  %sub51 = sub nsw i32 %tmp_49, %tmp_50
  store i32 %sub51, i32* %s1, align 4
  %tmp_52 = load i32, i32* %s1, align 4
  ret i32 %tmp_52
}
