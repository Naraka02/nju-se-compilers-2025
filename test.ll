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
  %AccessLoad = load i32, i32* @gc1, align 4
  %Mul = mul i32 %AccessLoad, 3
  %AccessLoad1 = load i32, i32* @g1, align 4
  %Add = add i32 %Mul, %AccessLoad1
  store i32 %Add, i32* %a1, align 4
  %AccessLoad2 = load i32, i32* @g2, align 4
  %Mod = srem i32 %AccessLoad2, 6
  %AccessLoad3 = load i32, i32* @gc2, align 4
  %Mul4 = mul i32 %Mod, %AccessLoad3
  %a2 = alloca i32, align 4
  store i32 %Mul4, i32* %a2, align 4
  %a3 = alloca i32, align 4
  %AccessLoad5 = load i32, i32* %a1, align 4
  %Mul6 = mul i32 %AccessLoad5, 8
  store i32 %Mul6, i32* %a3, align 4
  %a4 = alloca i32, align 4
  %AccessLoad7 = load i32, i32* %a2, align 4
  %AccessLoad8 = load i32, i32* @g3, align 4
  %Add9 = add i32 %AccessLoad7, %AccessLoad8
  %Div = sdiv i32 %Add9, 4
  store i32 %Div, i32* %a4, align 4
  %AccessLoad10 = load i32, i32* %a3, align 4
  %AccessLoad11 = load i32, i32* @g4, align 4
  %Sub = sub i32 %AccessLoad10, %AccessLoad11
  %a5 = alloca i32, align 4
  store i32 %Sub, i32* %a5, align 4
  %a6 = alloca i32, align 4
  %AccessLoad12 = load i32, i32* %a5, align 4
  %Mod13 = srem i32 %AccessLoad12, 128
  %AccessLoad14 = load i32, i32* %a1, align 4
  %Add15 = add i32 %Mod13, %AccessLoad14
  store i32 %Add15, i32* %a6, align 4
  %a7 = alloca i32, align 4
  %AccessLoad16 = load i32, i32* @gc2, align 4
  %Mul17 = mul i32 %AccessLoad16, 3
  %AccessLoad18 = load i32, i32* %a6, align 4
  %Div19 = sdiv i32 %AccessLoad18, 8
  %Sub20 = sub i32 %Mul17, %Div19
  store i32 %Sub20, i32* %a7, align 4
  %a8 = alloca i32, align 4
  %AccessLoad21 = load i32, i32* %a7, align 4
  %neg = sub nsw i32 0, %AccessLoad21
  %AccessLoad22 = load i32, i32* @g1, align 4
  %AccessLoad23 = load i32, i32* @gc1, align 4
  %Add24 = add i32 %AccessLoad22, %AccessLoad23
  %Mul25 = mul i32 %neg, %Add24
  store i32 %Mul25, i32* %a8, align 4
  %b1 = alloca i32, align 4
  %AccessLoad26 = load i32, i32* %a8, align 4
  %AccessLoad27 = load i32, i32* @g2, align 4
  %Mul28 = mul i32 %AccessLoad27, 2
  %Add29 = add i32 %AccessLoad26, %Mul28
  store i32 %Add29, i32* %b1, align 4
  %AccessLoad30 = load i32, i32* %b1, align 4
  %Mod31 = srem i32 %AccessLoad30, 20
  %Mul32 = mul i32 %Mod31, 3
  %b2 = alloca i32, align 4
  store i32 %Mul32, i32* %b2, align 4
  %b3 = alloca i32, align 4
  %AccessLoad33 = load i32, i32* %b2, align 4
  %Mul34 = mul i32 %AccessLoad33, 4
  %Add35 = add i32 %Mul34, 3
  store i32 %Add35, i32* %b3, align 4
  %b4 = alloca i32, align 4
  %AccessLoad36 = load i32, i32* @g3, align 4
  %Mul37 = mul i32 %AccessLoad36, 5
  %AccessLoad38 = load i32, i32* %b3, align 4
  %Div39 = sdiv i32 %AccessLoad38, 7
  %Sub40 = sub i32 %Mul37, %Div39
  %AccessLoad41 = load i32, i32* %a5, align 4
  %Mod42 = srem i32 %AccessLoad41, 10
  %Mul43 = mul i32 %Mod42, 2
  %Add44 = add i32 %Sub40, %Mul43
  store i32 %Add44, i32* %b4, align 4
  %AccessLoad45 = load i32, i32* %b4, align 4
  %AccessLoad46 = load i32, i32* @gc1, align 4
  %Mul47 = mul i32 %AccessLoad45, %AccessLoad46
  %b5 = alloca i32, align 4
  store i32 %Mul47, i32* %b5, align 4
  %b6 = alloca i32, align 4
  %AccessLoad48 = load i32, i32* %b5, align 4
  %Mul49 = mul i32 %AccessLoad48, 2
  %Add50 = add i32 %Mul49, 31
  store i32 %Add50, i32* %b6, align 4
  %b7 = alloca i32, align 4
  %AccessLoad51 = load i32, i32* %b6, align 4
  %Mod52 = srem i32 %AccessLoad51, 50
  %AccessLoad53 = load i32, i32* @gc3, align 4
  %Add54 = add i32 %Mod52, %AccessLoad53
  %Mod55 = srem i32 %Add54, 32
  %Mul56 = mul i32 %Mod55, 3
  store i32 %Mul56, i32* %b7, align 4
  %b8 = alloca i32, align 4
  %AccessLoad57 = load i32, i32* %b7, align 4
  %Mul58 = mul i32 %AccessLoad57, 8
  %Sub59 = sub i32 %Mul58, 17
  store i32 %Sub59, i32* %b8, align 4
  %b9 = alloca i32, align 4
  %AccessLoad60 = load i32, i32* %b8, align 4
  %Div61 = sdiv i32 %AccessLoad60, 10
  %AccessLoad62 = load i32, i32* %a2, align 4
  %Mod63 = srem i32 %AccessLoad62, 7
  %Add64 = add i32 %Div61, %Mod63
  store i32 %Add64, i32* %b9, align 4
  %AccessLoad65 = load i32, i32* %b9, align 4
  %Mul66 = mul i32 %AccessLoad65, 4
  %Mod67 = srem i32 %Mul66, 97
  %b10 = alloca i32, align 4
  store i32 %Mod67, i32* %b10, align 4
  %c1 = alloca i32, align 4
  %AccessLoad68 = load i32, i32* %b10, align 4
  %AccessLoad69 = load i32, i32* @gc3, align 4
  %Mul70 = mul i32 %AccessLoad68, %AccessLoad69
  %AccessLoad71 = load i32, i32* @g4, align 4
  %Mod72 = srem i32 %AccessLoad71, 6
  %Mul73 = mul i32 %Mod72, 5
  %Add74 = add i32 %Mul70, %Mul73
  store i32 %Add74, i32* %c1, align 4
  %AccessLoad75 = load i32, i32* %c1, align 4
  %Mod76 = srem i32 %AccessLoad75, 256
  %Add77 = add i32 %Mod76, 1
  %c2 = alloca i32, align 4
  store i32 %Add77, i32* %c2, align 4
  %c3 = alloca i32, align 4
  %AccessLoad78 = load i32, i32* %c2, align 4
  %Mul79 = mul i32 %AccessLoad78, 2
  %Add80 = add i32 %Mul79, 1
  %Div81 = sdiv i32 %Add80, 3
  store i32 %Div81, i32* %c3, align 4
  %c4 = alloca i32, align 4
  %AccessLoad82 = load i32, i32* %c3, align 4
  %Mod83 = srem i32 %AccessLoad82, 50
  %Mul84 = mul i32 %Mod83, 3
  %AccessLoad85 = load i32, i32* @g1, align 4
  %Mul86 = mul i32 %AccessLoad85, 16
  %Add87 = add i32 %Mul84, %Mul86
  store i32 %Add87, i32* %c4, align 4
  %AccessLoad88 = load i32, i32* %c4, align 4
  %AccessLoad89 = load i32, i32* %a8, align 4
  %Add90 = add i32 %AccessLoad88, %AccessLoad89
  %c5 = alloca i32, align 4
  store i32 %Add90, i32* %c5, align 4
  %c6 = alloca i32, align 4
  %AccessLoad91 = load i32, i32* %c5, align 4
  %Mul92 = mul i32 %AccessLoad91, 8
  %Sub93 = sub i32 %Mul92, 255
  store i32 %Sub93, i32* %c6, align 4
  %c7 = alloca i32, align 4
  %AccessLoad94 = load i32, i32* %c6, align 4
  %Mod95 = srem i32 %AccessLoad94, 100
  %Mul96 = mul i32 %Mod95, 5
  %Add97 = add i32 %Mul96, 26
  store i32 %Add97, i32* %c7, align 4
  %c8 = alloca i32, align 4
  %AccessLoad98 = load i32, i32* %c7, align 4
  %Mul99 = mul i32 %AccessLoad98, 5
  store i32 %Mul99, i32* %c8, align 4
  %AccessLoad100 = load i32, i32* %c8, align 4
  %AccessLoad101 = load i32, i32* @g2, align 4
  %Mul102 = mul i32 %AccessLoad101, 2
  %Sub103 = sub i32 %AccessLoad100, %Mul102
  %c9 = alloca i32, align 4
  store i32 %Sub103, i32* %c9, align 4
  %c10 = alloca i32, align 4
  %AccessLoad104 = load i32, i32* %c9, align 4
  %AccessLoad105 = load i32, i32* @gc2, align 4
  %Mod106 = srem i32 %AccessLoad105, 3
  %Add107 = add i32 %Mod106, 2
  %Div108 = sdiv i32 %AccessLoad104, %Add107
  store i32 %Div108, i32* %c10, align 4
  %AccessLoad109 = load i32, i32* %a1, align 4
  %AccessLoad110 = load i32, i32* %b1, align 4
  %Add111 = add i32 %AccessLoad109, %AccessLoad110
  %AccessLoad112 = load i32, i32* %c1, align 4
  %Add113 = add i32 %Add111, %AccessLoad112
  %Mod114 = srem i32 %Add113, 97
  %d1 = alloca i32, align 4
  store i32 %Mod114, i32* %d1, align 4
  %d2 = alloca i32, align 4
  %AccessLoad115 = load i32, i32* %d1, align 4
  %Mul116 = mul i32 %AccessLoad115, 4
  %Mod117 = srem i32 %Mul116, 13
  %Add118 = add i32 34, %Mod117
  store i32 %Add118, i32* %d2, align 4
  %AccessLoad119 = load i32, i32* %c10, align 4
  %Mod120 = srem i32 %AccessLoad119, 50
  %Mul121 = mul i32 %Mod120, 3
  %d3 = alloca i32, align 4
  store i32 %Mul121, i32* %d3, align 4
  %d4 = alloca i32, align 4
  %AccessLoad122 = load i32, i32* %d2, align 4
  %Mul123 = mul i32 %AccessLoad122, 7
  %AccessLoad124 = load i32, i32* %d3, align 4
  %Add125 = add i32 %Mul123, %AccessLoad124
  store i32 %Add125, i32* %d4, align 4
  %AccessLoad126 = load i32, i32* %d4, align 4
  %Add127 = add i32 %AccessLoad126, 256
  store i32 %Add127, i32* %d4, align 4
  %d5 = alloca i32, align 4
  %AccessLoad128 = load i32, i32* %d4, align 4
  %Mul129 = mul i32 %AccessLoad128, 2
  %Add130 = add i32 %Mul129, 3
  store i32 %Add130, i32* %d5, align 4
  %AccessLoad131 = load i32, i32* %d5, align 4
  %Mod132 = srem i32 %AccessLoad131, 1000
  %Mul133 = mul i32 %Mod132, 2
  %d6 = alloca i32, align 4
  store i32 %Mul133, i32* %d6, align 4
  %AccessLoad134 = load i32, i32* @gc1, align 4
  %AccessLoad135 = load i32, i32* @gc2, align 4
  %Add136 = add i32 %AccessLoad134, %AccessLoad135
  %AccessLoad137 = load i32, i32* @gc3, align 4
  %Add138 = add i32 %Add136, %AccessLoad137
  %AccessLoad139 = load i32, i32* @g1, align 4
  %Add140 = add i32 %Add138, %AccessLoad139
  %AccessLoad141 = load i32, i32* @g2, align 4
  %Add142 = add i32 %Add140, %AccessLoad141
  %AccessLoad143 = load i32, i32* @g3, align 4
  %Add144 = add i32 %Add142, %AccessLoad143
  %AccessLoad145 = load i32, i32* @g4, align 4
  %Add146 = add i32 %Add144, %AccessLoad145
  %AccessLoad147 = load i32, i32* %a1, align 4
  %Add148 = add i32 %Add146, %AccessLoad147
  %AccessLoad149 = load i32, i32* %a2, align 4
  %Add150 = add i32 %Add148, %AccessLoad149
  %AccessLoad151 = load i32, i32* %a3, align 4
  %Add152 = add i32 %Add150, %AccessLoad151
  %AccessLoad153 = load i32, i32* %a4, align 4
  %Add154 = add i32 %Add152, %AccessLoad153
  %AccessLoad155 = load i32, i32* %a5, align 4
  %Add156 = add i32 %Add154, %AccessLoad155
  %AccessLoad157 = load i32, i32* %a6, align 4
  %Add158 = add i32 %Add156, %AccessLoad157
  %AccessLoad159 = load i32, i32* %a7, align 4
  %Add160 = add i32 %Add158, %AccessLoad159
  %AccessLoad161 = load i32, i32* %a8, align 4
  %Add162 = add i32 %Add160, %AccessLoad161
  %AccessLoad163 = load i32, i32* %b1, align 4
  %Add164 = add i32 %Add162, %AccessLoad163
  %AccessLoad165 = load i32, i32* %b2, align 4
  %Add166 = add i32 %Add164, %AccessLoad165
  %AccessLoad167 = load i32, i32* %b3, align 4
  %Add168 = add i32 %Add166, %AccessLoad167
  %AccessLoad169 = load i32, i32* %b4, align 4
  %Add170 = add i32 %Add168, %AccessLoad169
  %AccessLoad171 = load i32, i32* %b5, align 4
  %Add172 = add i32 %Add170, %AccessLoad171
  %AccessLoad173 = load i32, i32* %b6, align 4
  %Add174 = add i32 %Add172, %AccessLoad173
  %AccessLoad175 = load i32, i32* %b7, align 4
  %Add176 = add i32 %Add174, %AccessLoad175
  %AccessLoad177 = load i32, i32* %b8, align 4
  %Add178 = add i32 %Add176, %AccessLoad177
  %AccessLoad179 = load i32, i32* %b9, align 4
  %Add180 = add i32 %Add178, %AccessLoad179
  %AccessLoad181 = load i32, i32* %b10, align 4
  %Add182 = add i32 %Add180, %AccessLoad181
  %AccessLoad183 = load i32, i32* %c1, align 4
  %Add184 = add i32 %Add182, %AccessLoad183
  %AccessLoad185 = load i32, i32* %c2, align 4
  %Add186 = add i32 %Add184, %AccessLoad185
  %AccessLoad187 = load i32, i32* %c3, align 4
  %Add188 = add i32 %Add186, %AccessLoad187
  %AccessLoad189 = load i32, i32* %c4, align 4
  %Add190 = add i32 %Add188, %AccessLoad189
  %AccessLoad191 = load i32, i32* %c5, align 4
  %Add192 = add i32 %Add190, %AccessLoad191
  %AccessLoad193 = load i32, i32* %c6, align 4
  %Add194 = add i32 %Add192, %AccessLoad193
  %AccessLoad195 = load i32, i32* %c7, align 4
  %Add196 = add i32 %Add194, %AccessLoad195
  %AccessLoad197 = load i32, i32* %c8, align 4
  %Add198 = add i32 %Add196, %AccessLoad197
  %AccessLoad199 = load i32, i32* %c9, align 4
  %Add200 = add i32 %Add198, %AccessLoad199
  %AccessLoad201 = load i32, i32* %c10, align 4
  %Add202 = add i32 %Add200, %AccessLoad201
  %AccessLoad203 = load i32, i32* %d1, align 4
  %Add204 = add i32 %Add202, %AccessLoad203
  %AccessLoad205 = load i32, i32* %d2, align 4
  %Add206 = add i32 %Add204, %AccessLoad205
  %AccessLoad207 = load i32, i32* %d3, align 4
  %Add208 = add i32 %Add206, %AccessLoad207
  %AccessLoad209 = load i32, i32* %d4, align 4
  %Add210 = add i32 %Add208, %AccessLoad209
  %AccessLoad211 = load i32, i32* %d5, align 4
  %Add212 = add i32 %Add210, %AccessLoad211
  %AccessLoad213 = load i32, i32* %d6, align 4
  %Add214 = add i32 %Add212, %AccessLoad213
  ret i32 %Add214
}
