; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %x1 = alloca i32, align 4
  store i32 1, i32* %x1, align 4
  %x2 = alloca i32, align 4
  store i32 2, i32* %x2, align 4
  %x3 = alloca i32, align 4
  store i32 3, i32* %x3, align 4
  %x4 = alloca i32, align 4
  store i32 4, i32* %x4, align 4
  %x5 = alloca i32, align 4
  store i32 5, i32* %x5, align 4
  %x6 = alloca i32, align 4
  store i32 6, i32* %x6, align 4
  %x7 = alloca i32, align 4
  store i32 7, i32* %x7, align 4
  %x8 = alloca i32, align 4
  store i32 8, i32* %x8, align 4
  %x9 = alloca i32, align 4
  store i32 9, i32* %x9, align 4
  %x10 = alloca i32, align 4
  store i32 10, i32* %x10, align 4
  %x11 = alloca i32, align 4
  store i32 11, i32* %x11, align 4
  %x12 = alloca i32, align 4
  store i32 12, i32* %x12, align 4
  %x13 = alloca i32, align 4
  store i32 13, i32* %x13, align 4
  %x14 = alloca i32, align 4
  store i32 14, i32* %x14, align 4
  %x15 = alloca i32, align 4
  store i32 15, i32* %x15, align 4
  %x16 = alloca i32, align 4
  store i32 16, i32* %x16, align 4
  %x17 = alloca i32, align 4
  store i32 17, i32* %x17, align 4
  %x18 = alloca i32, align 4
  store i32 18, i32* %x18, align 4
  %x19 = alloca i32, align 4
  store i32 19, i32* %x19, align 4
  %x20 = alloca i32, align 4
  store i32 20, i32* %x20, align 4
  %x21 = alloca i32, align 4
  store i32 21, i32* %x21, align 4
  %x22 = alloca i32, align 4
  store i32 22, i32* %x22, align 4
  %x23 = alloca i32, align 4
  store i32 23, i32* %x23, align 4
  %x24 = alloca i32, align 4
  store i32 24, i32* %x24, align 4
  %x25 = alloca i32, align 4
  store i32 25, i32* %x25, align 4
  %tmp_ = load i32, i32* %x1, align 4
  %tmp_1 = load i32, i32* %x2, align 4
  %add = add nsw i32 %tmp_, %tmp_1
  %tmp_2 = load i32, i32* %x3, align 4
  %add3 = add nsw i32 %add, %tmp_2
  %tmp_4 = load i32, i32* %x4, align 4
  %add5 = add nsw i32 %add3, %tmp_4
  %tmp_6 = load i32, i32* %x5, align 4
  %add7 = add nsw i32 %add5, %tmp_6
  %tmp_8 = load i32, i32* %x6, align 4
  %add9 = add nsw i32 %add7, %tmp_8
  %tmp_10 = load i32, i32* %x7, align 4
  %add11 = add nsw i32 %add9, %tmp_10
  %tmp_12 = load i32, i32* %x8, align 4
  %add13 = add nsw i32 %add11, %tmp_12
  %tmp_14 = load i32, i32* %x9, align 4
  %add15 = add nsw i32 %add13, %tmp_14
  %tmp_16 = load i32, i32* %x10, align 4
  %add17 = add nsw i32 %add15, %tmp_16
  %tmp_18 = load i32, i32* %x11, align 4
  %add19 = add nsw i32 %add17, %tmp_18
  %tmp_20 = load i32, i32* %x12, align 4
  %add21 = add nsw i32 %add19, %tmp_20
  %tmp_22 = load i32, i32* %x13, align 4
  %add23 = add nsw i32 %add21, %tmp_22
  %tmp_24 = load i32, i32* %x14, align 4
  %add25 = add nsw i32 %add23, %tmp_24
  %tmp_26 = load i32, i32* %x15, align 4
  %add27 = add nsw i32 %add25, %tmp_26
  %tmp_28 = load i32, i32* %x16, align 4
  %add29 = add nsw i32 %add27, %tmp_28
  %tmp_30 = load i32, i32* %x17, align 4
  %add31 = add nsw i32 %add29, %tmp_30
  %tmp_32 = load i32, i32* %x18, align 4
  %add33 = add nsw i32 %add31, %tmp_32
  %tmp_34 = load i32, i32* %x19, align 4
  %add35 = add nsw i32 %add33, %tmp_34
  %tmp_36 = load i32, i32* %x20, align 4
  %add37 = add nsw i32 %add35, %tmp_36
  %tmp_38 = load i32, i32* %x21, align 4
  %add39 = add nsw i32 %add37, %tmp_38
  %tmp_40 = load i32, i32* %x22, align 4
  %add41 = add nsw i32 %add39, %tmp_40
  %tmp_42 = load i32, i32* %x23, align 4
  %add43 = add nsw i32 %add41, %tmp_42
  %tmp_44 = load i32, i32* %x24, align 4
  %add45 = add nsw i32 %add43, %tmp_44
  %tmp_46 = load i32, i32* %x25, align 4
  %add47 = add nsw i32 %add45, %tmp_46
  ret i32 %add47
}
