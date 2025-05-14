; ModuleID = 'module'
source_filename = "module"

@x = global i32 1
@y = global i32 2
@z = global i32 3
@a = global i32 4
@b = global i32 5
@c = global i32 6
@d = global i32 7
@e = global i32 8
@f = global i32 9
@g = global i32 10
@h = global i32 11
@i = global i32 12
@j = global i32 13
@k = global i32 14
@l = global i32 15
@m = global i32 16
@n = global i32 17
@o = global i32 18
@p = global i32 19
@q = global i32 20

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
  %tmp_ = load i32, i32* @x, align 4
  %add = add nsw i32 %tmp_, 1
  store i32 %add, i32* @x, align 4
  %tmp_1 = load i32, i32* @y, align 4
  %add2 = add nsw i32 %tmp_1, 2
  store i32 %add2, i32* @y, align 4
  %tmp_3 = load i32, i32* @z, align 4
  %add4 = add nsw i32 %tmp_3, 3
  store i32 %add4, i32* @z, align 4
  %tmp_5 = load i32, i32* @a, align 4
  %add6 = add nsw i32 %tmp_5, 4
  store i32 %add6, i32* @a, align 4
  %tmp_7 = load i32, i32* @b, align 4
  %add8 = add nsw i32 %tmp_7, 5
  store i32 %add8, i32* @b, align 4
  %tmp_9 = load i32, i32* @c, align 4
  %add10 = add nsw i32 %tmp_9, 6
  store i32 %add10, i32* @c, align 4
  %tmp_11 = load i32, i32* @d, align 4
  %add12 = add nsw i32 %tmp_11, 7
  store i32 %add12, i32* @d, align 4
  %tmp_13 = load i32, i32* @e, align 4
  %add14 = add nsw i32 %tmp_13, 8
  store i32 %add14, i32* @e, align 4
  %tmp_15 = load i32, i32* @f, align 4
  %add16 = add nsw i32 %tmp_15, 9
  store i32 %add16, i32* @f, align 4
  %tmp_17 = load i32, i32* @g, align 4
  %add18 = add nsw i32 %tmp_17, 10
  store i32 %add18, i32* @g, align 4
  %tmp_19 = load i32, i32* @h, align 4
  %add20 = add nsw i32 %tmp_19, 11
  store i32 %add20, i32* @h, align 4
  %tmp_21 = load i32, i32* @i, align 4
  %add22 = add nsw i32 %tmp_21, 12
  store i32 %add22, i32* @i, align 4
  %tmp_23 = load i32, i32* @j, align 4
  %add24 = add nsw i32 %tmp_23, 13
  store i32 %add24, i32* @j, align 4
  %tmp_25 = load i32, i32* @k, align 4
  %add26 = add nsw i32 %tmp_25, 14
  store i32 %add26, i32* @k, align 4
  %tmp_27 = load i32, i32* @l, align 4
  %add28 = add nsw i32 %tmp_27, 15
  store i32 %add28, i32* @l, align 4
  %tmp_29 = load i32, i32* @m, align 4
  %add30 = add nsw i32 %tmp_29, 16
  store i32 %add30, i32* @m, align 4
  %tmp_31 = load i32, i32* @n, align 4
  %add32 = add nsw i32 %tmp_31, 17
  store i32 %add32, i32* @n, align 4
  %tmp_33 = load i32, i32* @o, align 4
  %add34 = add nsw i32 %tmp_33, 18
  store i32 %add34, i32* @o, align 4
  %tmp_35 = load i32, i32* @p, align 4
  %add36 = add nsw i32 %tmp_35, 19
  store i32 %add36, i32* @p, align 4
  %tmp_37 = load i32, i32* @q, align 4
  %add38 = add nsw i32 %tmp_37, 20
  store i32 %add38, i32* @q, align 4
  %tmp_39 = load i32, i32* %x1, align 4
  %mul = mul nsw i32 %tmp_39, 2
  store i32 %mul, i32* %x1, align 4
  %tmp_40 = load i32, i32* %x2, align 4
  %mul41 = mul nsw i32 %tmp_40, 2
  store i32 %mul41, i32* %x2, align 4
  %tmp_42 = load i32, i32* %x3, align 4
  %mul43 = mul nsw i32 %tmp_42, 2
  store i32 %mul43, i32* %x3, align 4
  %tmp_44 = load i32, i32* %x4, align 4
  %mul45 = mul nsw i32 %tmp_44, 2
  store i32 %mul45, i32* %x4, align 4
  %tmp_46 = load i32, i32* %x5, align 4
  %mul47 = mul nsw i32 %tmp_46, 2
  store i32 %mul47, i32* %x5, align 4
  %tmp_48 = load i32, i32* %x6, align 4
  %mul49 = mul nsw i32 %tmp_48, 2
  store i32 %mul49, i32* %x6, align 4
  %tmp_50 = load i32, i32* %x7, align 4
  %mul51 = mul nsw i32 %tmp_50, 2
  store i32 %mul51, i32* %x7, align 4
  %tmp_52 = load i32, i32* %x8, align 4
  %mul53 = mul nsw i32 %tmp_52, 2
  store i32 %mul53, i32* %x8, align 4
  %tmp_54 = load i32, i32* %x9, align 4
  %mul55 = mul nsw i32 %tmp_54, 2
  store i32 %mul55, i32* %x9, align 4
  %tmp_56 = load i32, i32* %x10, align 4
  %mul57 = mul nsw i32 %tmp_56, 2
  store i32 %mul57, i32* %x10, align 4
  %tmp_58 = load i32, i32* %x11, align 4
  %mul59 = mul nsw i32 %tmp_58, 2
  store i32 %mul59, i32* %x11, align 4
  %tmp_60 = load i32, i32* %x12, align 4
  %mul61 = mul nsw i32 %tmp_60, 2
  store i32 %mul61, i32* %x12, align 4
  %tmp_62 = load i32, i32* %x13, align 4
  %mul63 = mul nsw i32 %tmp_62, 2
  store i32 %mul63, i32* %x13, align 4
  %tmp_64 = load i32, i32* %x14, align 4
  %mul65 = mul nsw i32 %tmp_64, 2
  store i32 %mul65, i32* %x14, align 4
  %tmp_66 = load i32, i32* %x15, align 4
  %mul67 = mul nsw i32 %tmp_66, 2
  store i32 %mul67, i32* %x15, align 4
  %tmp_68 = load i32, i32* %x16, align 4
  %mul69 = mul nsw i32 %tmp_68, 2
  store i32 %mul69, i32* %x16, align 4
  %tmp_70 = load i32, i32* %x17, align 4
  %mul71 = mul nsw i32 %tmp_70, 2
  store i32 %mul71, i32* %x17, align 4
  %tmp_72 = load i32, i32* %x18, align 4
  %mul73 = mul nsw i32 %tmp_72, 2
  store i32 %mul73, i32* %x18, align 4
  %tmp_74 = load i32, i32* %x19, align 4
  %mul75 = mul nsw i32 %tmp_74, 2
  store i32 %mul75, i32* %x19, align 4
  %tmp_76 = load i32, i32* %x20, align 4
  %mul77 = mul nsw i32 %tmp_76, 2
  store i32 %mul77, i32* %x20, align 4
  %tmp_78 = load i32, i32* %x1, align 4
  %tmp_79 = load i32, i32* %x2, align 4
  %add80 = add nsw i32 %tmp_78, %tmp_79
  %tmp_81 = load i32, i32* %x3, align 4
  %add82 = add nsw i32 %add80, %tmp_81
  %tmp_83 = load i32, i32* %x4, align 4
  %add84 = add nsw i32 %add82, %tmp_83
  %tmp_85 = load i32, i32* %x5, align 4
  %add86 = add nsw i32 %add84, %tmp_85
  %tmp_87 = load i32, i32* %x6, align 4
  %add88 = add nsw i32 %add86, %tmp_87
  %tmp_89 = load i32, i32* %x7, align 4
  %add90 = add nsw i32 %add88, %tmp_89
  %tmp_91 = load i32, i32* %x8, align 4
  %add92 = add nsw i32 %add90, %tmp_91
  %tmp_93 = load i32, i32* %x9, align 4
  %add94 = add nsw i32 %add92, %tmp_93
  %tmp_95 = load i32, i32* %x10, align 4
  %add96 = add nsw i32 %add94, %tmp_95
  %tmp_97 = load i32, i32* %x11, align 4
  %add98 = add nsw i32 %add96, %tmp_97
  %tmp_99 = load i32, i32* %x12, align 4
  %add100 = add nsw i32 %add98, %tmp_99
  %tmp_101 = load i32, i32* %x13, align 4
  %add102 = add nsw i32 %add100, %tmp_101
  %tmp_103 = load i32, i32* %x14, align 4
  %add104 = add nsw i32 %add102, %tmp_103
  %tmp_105 = load i32, i32* %x15, align 4
  %add106 = add nsw i32 %add104, %tmp_105
  %tmp_107 = load i32, i32* %x16, align 4
  %add108 = add nsw i32 %add106, %tmp_107
  %tmp_109 = load i32, i32* %x17, align 4
  %add110 = add nsw i32 %add108, %tmp_109
  %tmp_111 = load i32, i32* %x18, align 4
  %add112 = add nsw i32 %add110, %tmp_111
  %tmp_113 = load i32, i32* %x19, align 4
  %add114 = add nsw i32 %add112, %tmp_113
  %tmp_115 = load i32, i32* %x20, align 4
  %add116 = add nsw i32 %add114, %tmp_115
  %tmp_117 = load i32, i32* @x, align 4
  %add118 = add nsw i32 %add116, %tmp_117
  %tmp_119 = load i32, i32* @y, align 4
  %add120 = add nsw i32 %add118, %tmp_119
  %tmp_121 = load i32, i32* @z, align 4
  %add122 = add nsw i32 %add120, %tmp_121
  %tmp_123 = load i32, i32* @a, align 4
  %add124 = add nsw i32 %add122, %tmp_123
  %tmp_125 = load i32, i32* @b, align 4
  %add126 = add nsw i32 %add124, %tmp_125
  %tmp_127 = load i32, i32* @c, align 4
  %add128 = add nsw i32 %add126, %tmp_127
  %tmp_129 = load i32, i32* @d, align 4
  %add130 = add nsw i32 %add128, %tmp_129
  %tmp_131 = load i32, i32* @e, align 4
  %add132 = add nsw i32 %add130, %tmp_131
  %tmp_133 = load i32, i32* @f, align 4
  %add134 = add nsw i32 %add132, %tmp_133
  %tmp_135 = load i32, i32* @g, align 4
  %add136 = add nsw i32 %add134, %tmp_135
  %tmp_137 = load i32, i32* @h, align 4
  %add138 = add nsw i32 %add136, %tmp_137
  %tmp_139 = load i32, i32* @i, align 4
  %add140 = add nsw i32 %add138, %tmp_139
  %tmp_141 = load i32, i32* @j, align 4
  %add142 = add nsw i32 %add140, %tmp_141
  %tmp_143 = load i32, i32* @k, align 4
  %add144 = add nsw i32 %add142, %tmp_143
  %tmp_145 = load i32, i32* @l, align 4
  %add146 = add nsw i32 %add144, %tmp_145
  %tmp_147 = load i32, i32* @m, align 4
  %add148 = add nsw i32 %add146, %tmp_147
  %tmp_149 = load i32, i32* @n, align 4
  %add150 = add nsw i32 %add148, %tmp_149
  %tmp_151 = load i32, i32* @o, align 4
  %add152 = add nsw i32 %add150, %tmp_151
  %tmp_153 = load i32, i32* @p, align 4
  %add154 = add nsw i32 %add152, %tmp_153
  %tmp_155 = load i32, i32* @q, align 4
  %add156 = add nsw i32 %add154, %tmp_155
  ret i32 %add156
}
