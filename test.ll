; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %max = alloca i32, align 4
  store i32 5, i32* %max, align 4
  %count = alloca i32, align 4
  store i32 0, i32* %count, align 4
  br label %while.cond

while.cond:                                       ; preds = %while.body, %mainEntry
  %tmp_ = load i32, i32* %i, align 4
  %tmp_1 = load i32, i32* %max, align 4
  %cmp = icmp slt i32 %tmp_, %tmp_1
  br i1 %cmp, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  %x1 = alloca i32, align 4
  store i32 10, i32* %x1, align 4
  %x2 = alloca i32, align 4
  store i32 10, i32* %x2, align 4
  %x3 = alloca i32, align 4
  store i32 10, i32* %x3, align 4
  %x4 = alloca i32, align 4
  store i32 10, i32* %x4, align 4
  %x5 = alloca i32, align 4
  store i32 10, i32* %x5, align 4
  %x6 = alloca i32, align 4
  store i32 10, i32* %x6, align 4
  %x7 = alloca i32, align 4
  store i32 10, i32* %x7, align 4
  %x8 = alloca i32, align 4
  store i32 10, i32* %x8, align 4
  %x9 = alloca i32, align 4
  store i32 10, i32* %x9, align 4
  %x10 = alloca i32, align 4
  store i32 10, i32* %x10, align 4
  %x11 = alloca i32, align 4
  store i32 10, i32* %x11, align 4
  %x12 = alloca i32, align 4
  store i32 10, i32* %x12, align 4
  %x13 = alloca i32, align 4
  store i32 10, i32* %x13, align 4
  %x14 = alloca i32, align 4
  store i32 10, i32* %x14, align 4
  %x15 = alloca i32, align 4
  store i32 10, i32* %x15, align 4
  %x16 = alloca i32, align 4
  store i32 10, i32* %x16, align 4
  %x17 = alloca i32, align 4
  store i32 10, i32* %x17, align 4
  %x18 = alloca i32, align 4
  store i32 10, i32* %x18, align 4
  %x19 = alloca i32, align 4
  store i32 10, i32* %x19, align 4
  %x20 = alloca i32, align 4
  store i32 10, i32* %x20, align 4
  %x21 = alloca i32, align 4
  store i32 10, i32* %x21, align 4
  %x22 = alloca i32, align 4
  store i32 10, i32* %x22, align 4
  %x23 = alloca i32, align 4
  store i32 10, i32* %x23, align 4
  %x24 = alloca i32, align 4
  store i32 10, i32* %x24, align 4
  %x25 = alloca i32, align 4
  store i32 10, i32* %x25, align 4
  %x26 = alloca i32, align 4
  store i32 10, i32* %x26, align 4
  %x27 = alloca i32, align 4
  store i32 10, i32* %x27, align 4
  %x28 = alloca i32, align 4
  store i32 10, i32* %x28, align 4
  %x29 = alloca i32, align 4
  store i32 10, i32* %x29, align 4
  %x30 = alloca i32, align 4
  store i32 10, i32* %x30, align 4
  %x31 = alloca i32, align 4
  store i32 10, i32* %x31, align 4
  %x32 = alloca i32, align 4
  store i32 10, i32* %x32, align 4
  %tmp_2 = load i32, i32* %count, align 4
  %tmp_3 = load i32, i32* %x1, align 4
  %add = add nsw i32 %tmp_2, %tmp_3
  %tmp_4 = load i32, i32* %x2, align 4
  %add5 = add nsw i32 %add, %tmp_4
  %tmp_6 = load i32, i32* %x3, align 4
  %add7 = add nsw i32 %add5, %tmp_6
  %tmp_8 = load i32, i32* %x4, align 4
  %add9 = add nsw i32 %add7, %tmp_8
  %tmp_10 = load i32, i32* %x5, align 4
  %add11 = add nsw i32 %add9, %tmp_10
  %tmp_12 = load i32, i32* %x6, align 4
  %add13 = add nsw i32 %add11, %tmp_12
  %tmp_14 = load i32, i32* %x7, align 4
  %add15 = add nsw i32 %add13, %tmp_14
  %tmp_16 = load i32, i32* %x8, align 4
  %add17 = add nsw i32 %add15, %tmp_16
  %tmp_18 = load i32, i32* %x9, align 4
  %add19 = add nsw i32 %add17, %tmp_18
  store i32 %add19, i32* %count, align 4
  %tmp_20 = load i32, i32* %count, align 4
  %tmp_21 = load i32, i32* %x10, align 4
  %add22 = add nsw i32 %tmp_20, %tmp_21
  %tmp_23 = load i32, i32* %x11, align 4
  %add24 = add nsw i32 %add22, %tmp_23
  %tmp_25 = load i32, i32* %x12, align 4
  %add26 = add nsw i32 %add24, %tmp_25
  %tmp_27 = load i32, i32* %x13, align 4
  %add28 = add nsw i32 %add26, %tmp_27
  %tmp_29 = load i32, i32* %x14, align 4
  %add30 = add nsw i32 %add28, %tmp_29
  %tmp_31 = load i32, i32* %x15, align 4
  %add32 = add nsw i32 %add30, %tmp_31
  %tmp_33 = load i32, i32* %x16, align 4
  %add34 = add nsw i32 %add32, %tmp_33
  %tmp_35 = load i32, i32* %x17, align 4
  %add36 = add nsw i32 %add34, %tmp_35
  %tmp_37 = load i32, i32* %x18, align 4
  %add38 = add nsw i32 %add36, %tmp_37
  %tmp_39 = load i32, i32* %x19, align 4
  %add40 = add nsw i32 %add38, %tmp_39
  store i32 %add40, i32* %count, align 4
  %tmp_41 = load i32, i32* %count, align 4
  %tmp_42 = load i32, i32* %x20, align 4
  %add43 = add nsw i32 %tmp_41, %tmp_42
  %tmp_44 = load i32, i32* %x21, align 4
  %add45 = add nsw i32 %add43, %tmp_44
  %tmp_46 = load i32, i32* %x22, align 4
  %add47 = add nsw i32 %add45, %tmp_46
  %tmp_48 = load i32, i32* %x23, align 4
  %add49 = add nsw i32 %add47, %tmp_48
  %tmp_50 = load i32, i32* %x24, align 4
  %add51 = add nsw i32 %add49, %tmp_50
  %tmp_52 = load i32, i32* %x25, align 4
  %add53 = add nsw i32 %add51, %tmp_52
  %tmp_54 = load i32, i32* %x26, align 4
  %add55 = add nsw i32 %add53, %tmp_54
  %tmp_56 = load i32, i32* %x27, align 4
  %add57 = add nsw i32 %add55, %tmp_56
  %tmp_58 = load i32, i32* %x28, align 4
  %add59 = add nsw i32 %add57, %tmp_58
  %tmp_60 = load i32, i32* %x29, align 4
  %add61 = add nsw i32 %add59, %tmp_60
  store i32 %add61, i32* %count, align 4
  %tmp_62 = load i32, i32* %count, align 4
  %tmp_63 = load i32, i32* %x30, align 4
  %add64 = add nsw i32 %tmp_62, %tmp_63
  %tmp_65 = load i32, i32* %x31, align 4
  %add66 = add nsw i32 %add64, %tmp_65
  %tmp_67 = load i32, i32* %x32, align 4
  %add68 = add nsw i32 %add66, %tmp_67
  store i32 %add68, i32* %count, align 4
  %tmp_69 = load i32, i32* %i, align 4
  %add70 = add nsw i32 %tmp_69, 1
  store i32 %add70, i32* %i, align 4
  br label %while.cond

while.end:                                        ; preds = %while.cond
  %tmp_71 = load i32, i32* %count, align 4
  %tmp_72 = load i32, i32* %i, align 4
  %add73 = add nsw i32 %tmp_71, %tmp_72
  %cmp74 = icmp sgt i32 %add73, 0
  br i1 %cmp74, label %if.then, label %if.else

if.then:                                          ; preds = %while.end
  %tmp_75 = load i32, i32* %count, align 4
  %add76 = add nsw i32 %tmp_75, 1
  store i32 %add76, i32* %count, align 4
  br label %if.end

if.else:                                          ; preds = %while.end
  %tmp_77 = load i32, i32* %count, align 4
  %sub = sub nsw i32 %tmp_77, 1
  store i32 %sub, i32* %count, align 4
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  %tmp_78 = load i32, i32* %count, align 4
  ret i32 %tmp_78
}
