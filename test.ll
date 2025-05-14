; ModuleID = 'module'
source_filename = "module"

@gc1 = global i32 2
@gc2 = global i32 5
@gc3 = global i32 7
@g1 = global i32 3
@g2 = global i32 11
@g3 = global i32 13
@g4 = global i32 17

define i32 @main() {
mainEntry:
  %a1 = alloca i32, align 4
  %tmp_ = load i32, i32* @gc1, align 4
  %mul = mul nsw i32 %tmp_, 3
  %tmp_1 = load i32, i32* @g1, align 4
  %add = add nsw i32 %mul, %tmp_1
  store i32 %add, i32* %a1, align 4
  %tmp_2 = load i32, i32* @g2, align 4
  %rem = srem i32 %tmp_2, 6
  %tmp_3 = load i32, i32* @gc2, align 4
  %mul4 = mul nsw i32 %rem, %tmp_3
  %a2 = alloca i32, align 4
  store i32 %mul4, i32* %a2, align 4
  %a3 = alloca i32, align 4
  %tmp_5 = load i32, i32* %a1, align 4
  %mul6 = mul nsw i32 %tmp_5, 8
  store i32 %mul6, i32* %a3, align 4
  %a4 = alloca i32, align 4
  %tmp_7 = load i32, i32* %a2, align 4
  %tmp_8 = load i32, i32* @g3, align 4
  %add9 = add nsw i32 %tmp_7, %tmp_8
  %div = sdiv i32 %add9, 4
  store i32 %div, i32* %a4, align 4
  %tmp_10 = load i32, i32* %a3, align 4
  %tmp_11 = load i32, i32* @g4, align 4
  %sub = sub nsw i32 %tmp_10, %tmp_11
  %a5 = alloca i32, align 4
  store i32 %sub, i32* %a5, align 4
  %a6 = alloca i32, align 4
  %tmp_12 = load i32, i32* %a5, align 4
  %rem13 = srem i32 %tmp_12, 128
  %tmp_14 = load i32, i32* %a1, align 4
  %add15 = add nsw i32 %rem13, %tmp_14
  store i32 %add15, i32* %a6, align 4
  %a7 = alloca i32, align 4
  %tmp_16 = load i32, i32* @gc2, align 4
  %mul17 = mul nsw i32 %tmp_16, 3
  %tmp_18 = load i32, i32* %a6, align 4
  %div19 = sdiv i32 %tmp_18, 8
  %sub20 = sub nsw i32 %mul17, %div19
  store i32 %sub20, i32* %a7, align 4
  %a8 = alloca i32, align 4
  %tmp_21 = load i32, i32* %a7, align 4
  %neg = sub nsw i32 0, %tmp_21
  %tmp_22 = load i32, i32* @g1, align 4
  %tmp_23 = load i32, i32* @gc1, align 4
  %add24 = add nsw i32 %tmp_22, %tmp_23
  %mul25 = mul nsw i32 %neg, %add24
  store i32 %mul25, i32* %a8, align 4
  %b1 = alloca i32, align 4
  %tmp_26 = load i32, i32* %a8, align 4
  %tmp_27 = load i32, i32* @g2, align 4
  %mul28 = mul nsw i32 %tmp_27, 2
  %add29 = add nsw i32 %tmp_26, %mul28
  store i32 %add29, i32* %b1, align 4
  %tmp_30 = load i32, i32* %b1, align 4
  %rem31 = srem i32 %tmp_30, 20
  %mul32 = mul nsw i32 %rem31, 3
  %b2 = alloca i32, align 4
  store i32 %mul32, i32* %b2, align 4
  %b3 = alloca i32, align 4
  %tmp_33 = load i32, i32* %b2, align 4
  %mul34 = mul nsw i32 %tmp_33, 4
  %add35 = add nsw i32 %mul34, 3
  store i32 %add35, i32* %b3, align 4
  %b4 = alloca i32, align 4
  %tmp_36 = load i32, i32* @g3, align 4
  %mul37 = mul nsw i32 %tmp_36, 5
  %tmp_38 = load i32, i32* %b3, align 4
  %div39 = sdiv i32 %tmp_38, 7
  %sub40 = sub nsw i32 %mul37, %div39
  %tmp_41 = load i32, i32* %a5, align 4
  %rem42 = srem i32 %tmp_41, 10
  %mul43 = mul nsw i32 %rem42, 2
  %add44 = add nsw i32 %sub40, %mul43
  store i32 %add44, i32* %b4, align 4
  %tmp_45 = load i32, i32* %b4, align 4
  %tmp_46 = load i32, i32* @gc1, align 4
  %mul47 = mul nsw i32 %tmp_45, %tmp_46
  %b5 = alloca i32, align 4
  store i32 %mul47, i32* %b5, align 4
  %b6 = alloca i32, align 4
  %tmp_48 = load i32, i32* %b5, align 4
  %mul49 = mul nsw i32 %tmp_48, 2
  %add50 = add nsw i32 %mul49, 31
  store i32 %add50, i32* %b6, align 4
  %b7 = alloca i32, align 4
  %tmp_51 = load i32, i32* %b6, align 4
  %rem52 = srem i32 %tmp_51, 50
  %tmp_53 = load i32, i32* @gc3, align 4
  %add54 = add nsw i32 %rem52, %tmp_53
  %rem55 = srem i32 %add54, 32
  %mul56 = mul nsw i32 %rem55, 3
  store i32 %mul56, i32* %b7, align 4
  %b8 = alloca i32, align 4
  %tmp_57 = load i32, i32* %b7, align 4
  %mul58 = mul nsw i32 %tmp_57, 8
  %sub59 = sub nsw i32 %mul58, 17
  store i32 %sub59, i32* %b8, align 4
  %b9 = alloca i32, align 4
  %tmp_60 = load i32, i32* %b8, align 4
  %div61 = sdiv i32 %tmp_60, 10
  %tmp_62 = load i32, i32* %a2, align 4
  %rem63 = srem i32 %tmp_62, 7
  %add64 = add nsw i32 %div61, %rem63
  store i32 %add64, i32* %b9, align 4
  %tmp_65 = load i32, i32* %b9, align 4
  %mul66 = mul nsw i32 %tmp_65, 4
  %rem67 = srem i32 %mul66, 97
  %b10 = alloca i32, align 4
  store i32 %rem67, i32* %b10, align 4
  %c1 = alloca i32, align 4
  %tmp_68 = load i32, i32* %b10, align 4
  %tmp_69 = load i32, i32* @gc3, align 4
  %mul70 = mul nsw i32 %tmp_68, %tmp_69
  %tmp_71 = load i32, i32* @g4, align 4
  %rem72 = srem i32 %tmp_71, 6
  %mul73 = mul nsw i32 %rem72, 5
  %add74 = add nsw i32 %mul70, %mul73
  store i32 %add74, i32* %c1, align 4
  %tmp_75 = load i32, i32* %c1, align 4
  %rem76 = srem i32 %tmp_75, 256
  %add77 = add nsw i32 %rem76, 1
  %c2 = alloca i32, align 4
  store i32 %add77, i32* %c2, align 4
  %c3 = alloca i32, align 4
  %tmp_78 = load i32, i32* %c2, align 4
  %mul79 = mul nsw i32 %tmp_78, 2
  %add80 = add nsw i32 %mul79, 1
  %div81 = sdiv i32 %add80, 3
  store i32 %div81, i32* %c3, align 4
  %c4 = alloca i32, align 4
  %tmp_82 = load i32, i32* %c3, align 4
  %rem83 = srem i32 %tmp_82, 50
  %mul84 = mul nsw i32 %rem83, 3
  %tmp_85 = load i32, i32* @g1, align 4
  %mul86 = mul nsw i32 %tmp_85, 16
  %add87 = add nsw i32 %mul84, %mul86
  store i32 %add87, i32* %c4, align 4
  %tmp_88 = load i32, i32* %c4, align 4
  %tmp_89 = load i32, i32* %a8, align 4
  %add90 = add nsw i32 %tmp_88, %tmp_89
  %c5 = alloca i32, align 4
  store i32 %add90, i32* %c5, align 4
  %c6 = alloca i32, align 4
  %tmp_91 = load i32, i32* %c5, align 4
  %mul92 = mul nsw i32 %tmp_91, 8
  %sub93 = sub nsw i32 %mul92, 255
  store i32 %sub93, i32* %c6, align 4
  %c7 = alloca i32, align 4
  %tmp_94 = load i32, i32* %c6, align 4
  %rem95 = srem i32 %tmp_94, 100
  %mul96 = mul nsw i32 %rem95, 5
  %add97 = add nsw i32 %mul96, 26
  store i32 %add97, i32* %c7, align 4
  %c8 = alloca i32, align 4
  %tmp_98 = load i32, i32* %c7, align 4
  %mul99 = mul nsw i32 %tmp_98, 5
  store i32 %mul99, i32* %c8, align 4
  %tmp_100 = load i32, i32* %c8, align 4
  %tmp_101 = load i32, i32* @g2, align 4
  %mul102 = mul nsw i32 %tmp_101, 2
  %sub103 = sub nsw i32 %tmp_100, %mul102
  %c9 = alloca i32, align 4
  store i32 %sub103, i32* %c9, align 4
  %c10 = alloca i32, align 4
  %tmp_104 = load i32, i32* %c9, align 4
  %tmp_105 = load i32, i32* @gc2, align 4
  %rem106 = srem i32 %tmp_105, 3
  %add107 = add nsw i32 %rem106, 2
  %div108 = sdiv i32 %tmp_104, %add107
  store i32 %div108, i32* %c10, align 4
  %tmp_109 = load i32, i32* %a1, align 4
  %tmp_110 = load i32, i32* %b1, align 4
  %add111 = add nsw i32 %tmp_109, %tmp_110
  %tmp_112 = load i32, i32* %c1, align 4
  %add113 = add nsw i32 %add111, %tmp_112
  %rem114 = srem i32 %add113, 97
  %d1 = alloca i32, align 4
  store i32 %rem114, i32* %d1, align 4
  %d2 = alloca i32, align 4
  %tmp_115 = load i32, i32* %d1, align 4
  %mul116 = mul nsw i32 %tmp_115, 4
  %rem117 = srem i32 %mul116, 13
  %add118 = add nsw i32 34, %rem117
  store i32 %add118, i32* %d2, align 4
  %tmp_119 = load i32, i32* %c10, align 4
  %rem120 = srem i32 %tmp_119, 50
  %mul121 = mul nsw i32 %rem120, 3
  %d3 = alloca i32, align 4
  store i32 %mul121, i32* %d3, align 4
  %d4 = alloca i32, align 4
  %tmp_122 = load i32, i32* %d2, align 4
  %mul123 = mul nsw i32 %tmp_122, 7
  %tmp_124 = load i32, i32* %d3, align 4
  %add125 = add nsw i32 %mul123, %tmp_124
  store i32 %add125, i32* %d4, align 4
  %tmp_126 = load i32, i32* %d4, align 4
  %add127 = add nsw i32 %tmp_126, 256
  store i32 %add127, i32* %d4, align 4
  %d5 = alloca i32, align 4
  %tmp_128 = load i32, i32* %d4, align 4
  %mul129 = mul nsw i32 %tmp_128, 2
  %add130 = add nsw i32 %mul129, 3
  store i32 %add130, i32* %d5, align 4
  %tmp_131 = load i32, i32* %d5, align 4
  %rem132 = srem i32 %tmp_131, 1000
  %mul133 = mul nsw i32 %rem132, 2
  %d6 = alloca i32, align 4
  store i32 %mul133, i32* %d6, align 4
  %tmp_134 = load i32, i32* @gc1, align 4
  %tmp_135 = load i32, i32* @gc2, align 4
  %add136 = add nsw i32 %tmp_134, %tmp_135
  %tmp_137 = load i32, i32* @gc3, align 4
  %add138 = add nsw i32 %add136, %tmp_137
  %tmp_139 = load i32, i32* @g1, align 4
  %add140 = add nsw i32 %add138, %tmp_139
  %tmp_141 = load i32, i32* @g2, align 4
  %add142 = add nsw i32 %add140, %tmp_141
  %tmp_143 = load i32, i32* @g3, align 4
  %add144 = add nsw i32 %add142, %tmp_143
  %tmp_145 = load i32, i32* @g4, align 4
  %add146 = add nsw i32 %add144, %tmp_145
  %tmp_147 = load i32, i32* %a1, align 4
  %add148 = add nsw i32 %add146, %tmp_147
  %tmp_149 = load i32, i32* %a2, align 4
  %add150 = add nsw i32 %add148, %tmp_149
  %tmp_151 = load i32, i32* %a3, align 4
  %add152 = add nsw i32 %add150, %tmp_151
  %tmp_153 = load i32, i32* %a4, align 4
  %add154 = add nsw i32 %add152, %tmp_153
  %tmp_155 = load i32, i32* %a5, align 4
  %add156 = add nsw i32 %add154, %tmp_155
  %tmp_157 = load i32, i32* %a6, align 4
  %add158 = add nsw i32 %add156, %tmp_157
  %tmp_159 = load i32, i32* %a7, align 4
  %add160 = add nsw i32 %add158, %tmp_159
  %tmp_161 = load i32, i32* %a8, align 4
  %add162 = add nsw i32 %add160, %tmp_161
  %tmp_163 = load i32, i32* %b1, align 4
  %add164 = add nsw i32 %add162, %tmp_163
  %tmp_165 = load i32, i32* %b2, align 4
  %add166 = add nsw i32 %add164, %tmp_165
  %tmp_167 = load i32, i32* %b3, align 4
  %add168 = add nsw i32 %add166, %tmp_167
  %tmp_169 = load i32, i32* %b4, align 4
  %add170 = add nsw i32 %add168, %tmp_169
  %tmp_171 = load i32, i32* %b5, align 4
  %add172 = add nsw i32 %add170, %tmp_171
  %tmp_173 = load i32, i32* %b6, align 4
  %add174 = add nsw i32 %add172, %tmp_173
  %tmp_175 = load i32, i32* %b7, align 4
  %add176 = add nsw i32 %add174, %tmp_175
  %tmp_177 = load i32, i32* %b8, align 4
  %add178 = add nsw i32 %add176, %tmp_177
  %tmp_179 = load i32, i32* %b9, align 4
  %add180 = add nsw i32 %add178, %tmp_179
  %tmp_181 = load i32, i32* %b10, align 4
  %add182 = add nsw i32 %add180, %tmp_181
  %tmp_183 = load i32, i32* %c1, align 4
  %add184 = add nsw i32 %add182, %tmp_183
  %tmp_185 = load i32, i32* %c2, align 4
  %add186 = add nsw i32 %add184, %tmp_185
  %tmp_187 = load i32, i32* %c3, align 4
  %add188 = add nsw i32 %add186, %tmp_187
  %tmp_189 = load i32, i32* %c4, align 4
  %add190 = add nsw i32 %add188, %tmp_189
  %tmp_191 = load i32, i32* %c5, align 4
  %add192 = add nsw i32 %add190, %tmp_191
  %tmp_193 = load i32, i32* %c6, align 4
  %add194 = add nsw i32 %add192, %tmp_193
  %tmp_195 = load i32, i32* %c7, align 4
  %add196 = add nsw i32 %add194, %tmp_195
  %tmp_197 = load i32, i32* %c8, align 4
  %add198 = add nsw i32 %add196, %tmp_197
  %tmp_199 = load i32, i32* %c9, align 4
  %add200 = add nsw i32 %add198, %tmp_199
  %tmp_201 = load i32, i32* %c10, align 4
  %add202 = add nsw i32 %add200, %tmp_201
  %tmp_203 = load i32, i32* %d1, align 4
  %add204 = add nsw i32 %add202, %tmp_203
  %tmp_205 = load i32, i32* %d2, align 4
  %add206 = add nsw i32 %add204, %tmp_205
  %tmp_207 = load i32, i32* %d3, align 4
  %add208 = add nsw i32 %add206, %tmp_207
  %tmp_209 = load i32, i32* %d4, align 4
  %add210 = add nsw i32 %add208, %tmp_209
  %tmp_211 = load i32, i32* %d5, align 4
  %add212 = add nsw i32 %add210, %tmp_211
  %tmp_213 = load i32, i32* %d6, align 4
  %add214 = add nsw i32 %add212, %tmp_213
  ret i32 %add214
}
