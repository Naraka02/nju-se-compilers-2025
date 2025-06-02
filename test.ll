; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %prime_sum = alloca i32, align 4
  store i32 0, i32* %prime_sum, align 4
  %num = alloca i32, align 4
  store i32 2, i32* %num, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge18, %mainEntry
  %AccessLoad = load i32, i32* %num, align 4
  %LE = icmp sle i32 %AccessLoad, 100
  br i1 %LE, label %WhileLoop, label %WhileMerge21

WhileLoop:                                        ; preds = %WhileCond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  %d = alloca i32, align 4
  store i32 2, i32* %d, align 4
  br label %WhileCond2

WhileCond2:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad3 = load i32, i32* %d, align 4
  %AccessLoad4 = load i32, i32* %d, align 4
  %Mul = mul i32 %AccessLoad3, %AccessLoad4
  %AccessLoad5 = load i32, i32* %num, align 4
  %LE6 = icmp sle i32 %Mul, %AccessLoad5
  br i1 %LE6, label %WhileLoop7, label %WhileMerge

WhileLoop7:                                       ; preds = %WhileCond2
  %AccessLoad8 = load i32, i32* %num, align 4
  %AccessLoad9 = load i32, i32* %d, align 4
  %Mod = srem i32 %AccessLoad8, %AccessLoad9
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfMerge

IfTrue:                                           ; preds = %WhileLoop7
  store i32 0, i32* %is_prime, align 4
  br label %WhileMerge

IfMerge:                                          ; preds = %WhileLoop7
  %AccessLoad10 = load i32, i32* %d, align 4
  %Add = add i32 %AccessLoad10, 1
  store i32 %Add, i32* %d, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %IfTrue, %WhileCond2
  %AccessLoad11 = load i32, i32* %is_prime, align 4
  %Eq12 = icmp eq i32 %AccessLoad11, 1
  br i1 %Eq12, label %IfTrue13, label %IfMerge18

IfTrue13:                                         ; preds = %WhileMerge
  %AccessLoad14 = load i32, i32* %prime_sum, align 4
  %AccessLoad15 = load i32, i32* %num, align 4
  %Add16 = add i32 %AccessLoad14, %AccessLoad15
  store i32 %Add16, i32* %prime_sum, align 4
  br label %IfMerge18

IfMerge18:                                        ; preds = %WhileMerge, %IfTrue13
  %AccessLoad19 = load i32, i32* %num, align 4
  %Add20 = add i32 %AccessLoad19, 1
  store i32 %Add20, i32* %num, align 4
  br label %WhileCond

WhileMerge21:                                     ; preds = %WhileCond
  %x = alloca i32, align 4
  store i32 48, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 18, i32* %y, align 4
  br label %WhileCond24

WhileCond24:                                      ; preds = %WhileLoop26, %WhileMerge21
  %AccessLoad25 = load i32, i32* %y, align 4
  %Neq = icmp ne i32 %AccessLoad25, 0
  br i1 %Neq, label %WhileLoop26, label %WhileMerge32

WhileLoop26:                                      ; preds = %WhileCond24
  %tmp = alloca i32, align 4
  %AccessLoad27 = load i32, i32* %y, align 4
  store i32 %AccessLoad27, i32* %tmp, align 4
  %AccessLoad28 = load i32, i32* %x, align 4
  %AccessLoad29 = load i32, i32* %y, align 4
  %Mod30 = srem i32 %AccessLoad28, %AccessLoad29
  store i32 %Mod30, i32* %y, align 4
  %AccessLoad31 = load i32, i32* %tmp, align 4
  store i32 %AccessLoad31, i32* %x, align 4
  br label %WhileCond24

WhileMerge32:                                     ; preds = %WhileCond24
  %gcd = alloca i32, align 4
  %AccessLoad33 = load i32, i32* %x, align 4
  store i32 %AccessLoad33, i32* %gcd, align 4
  %lcm = alloca i32, align 4
  %AccessLoad35 = load i32, i32* %gcd, align 4
  %Div = sdiv i32 48, %AccessLoad35
  %Mul37 = mul i32 %Div, 18
  store i32 %Mul37, i32* %lcm, align 4
  %factorial = alloca i32, align 4
  store i32 1, i32* %factorial, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %WhileCond38

WhileCond38:                                      ; preds = %WhileLoop42, %WhileMerge32
  %AccessLoad39 = load i32, i32* %i, align 4
  %LE41 = icmp sle i32 %AccessLoad39, 10
  br i1 %LE41, label %WhileLoop42, label %WhileMerge48

WhileLoop42:                                      ; preds = %WhileCond38
  %AccessLoad43 = load i32, i32* %factorial, align 4
  %AccessLoad44 = load i32, i32* %i, align 4
  %Mul45 = mul i32 %AccessLoad43, %AccessLoad44
  store i32 %Mul45, i32* %factorial, align 4
  %AccessLoad46 = load i32, i32* %i, align 4
  %Add47 = add i32 %AccessLoad46, 1
  store i32 %Add47, i32* %i, align 4
  br label %WhileCond38

WhileMerge48:                                     ; preds = %WhileCond38
  %start = alloca i32, align 4
  store i32 27, i32* %start, align 4
  %steps = alloca i32, align 4
  store i32 0, i32* %steps, align 4
  br label %WhileCond49

WhileCond49:                                      ; preds = %IfMerge63, %WhileMerge48
  %AccessLoad50 = load i32, i32* %start, align 4
  %Neq51 = icmp ne i32 %AccessLoad50, 1
  br i1 %Neq51, label %WhileLoop52, label %WhileMerge66

WhileLoop52:                                      ; preds = %WhileCond49
  %AccessLoad53 = load i32, i32* %start, align 4
  %Mod54 = srem i32 %AccessLoad53, 2
  %Eq55 = icmp eq i32 %Mod54, 0
  br i1 %Eq55, label %IfTrue56, label %IfFalse59

IfTrue56:                                         ; preds = %WhileLoop52
  %AccessLoad57 = load i32, i32* %start, align 4
  %Div58 = sdiv i32 %AccessLoad57, 2
  store i32 %Div58, i32* %start, align 4
  br label %IfMerge63

IfFalse59:                                        ; preds = %WhileLoop52
  %AccessLoad60 = load i32, i32* %start, align 4
  %Mul61 = mul i32 3, %AccessLoad60
  %Add62 = add i32 %Mul61, 1
  store i32 %Add62, i32* %start, align 4
  br label %IfMerge63

IfMerge63:                                        ; preds = %IfFalse59, %IfTrue56
  %AccessLoad64 = load i32, i32* %steps, align 4
  %Add65 = add i32 %AccessLoad64, 1
  store i32 %Add65, i32* %steps, align 4
  br label %WhileCond49

WhileMerge66:                                     ; preds = %WhileCond49
  %sumSquares = alloca i32, align 4
  store i32 0, i32* %sumSquares, align 4
  %j = alloca i32, align 4
  store i32 1, i32* %j, align 4
  br label %WhileCond67

WhileCond67:                                      ; preds = %WhileLoop71, %WhileMerge66
  %AccessLoad68 = load i32, i32* %j, align 4
  %LE70 = icmp sle i32 %AccessLoad68, 10
  br i1 %LE70, label %WhileLoop71, label %WhileMerge79

WhileLoop71:                                      ; preds = %WhileCond67
  %AccessLoad72 = load i32, i32* %sumSquares, align 4
  %AccessLoad73 = load i32, i32* %j, align 4
  %AccessLoad74 = load i32, i32* %j, align 4
  %Mul75 = mul i32 %AccessLoad73, %AccessLoad74
  %Add76 = add i32 %AccessLoad72, %Mul75
  store i32 %Add76, i32* %sumSquares, align 4
  %AccessLoad77 = load i32, i32* %j, align 4
  %Add78 = add i32 %AccessLoad77, 1
  store i32 %Add78, i32* %j, align 4
  br label %WhileCond67

WhileMerge79:                                     ; preds = %WhileCond67
  %oddProd = alloca i32, align 4
  store i32 1, i32* %oddProd, align 4
  store i32 1, i32* %j, align 4
  br label %WhileCond80

WhileCond80:                                      ; preds = %IfMerge93, %WhileMerge79
  %AccessLoad81 = load i32, i32* %j, align 4
  %LE83 = icmp sle i32 %AccessLoad81, 7
  br i1 %LE83, label %WhileLoop84, label %WhileMerge96

WhileLoop84:                                      ; preds = %WhileCond80
  %AccessLoad85 = load i32, i32* %j, align 4
  %Mod86 = srem i32 %AccessLoad85, 2
  %Neq87 = icmp ne i32 %Mod86, 0
  br i1 %Neq87, label %IfTrue88, label %IfMerge93

IfTrue88:                                         ; preds = %WhileLoop84
  %AccessLoad89 = load i32, i32* %oddProd, align 4
  %AccessLoad90 = load i32, i32* %j, align 4
  %Mul91 = mul i32 %AccessLoad89, %AccessLoad90
  store i32 %Mul91, i32* %oddProd, align 4
  br label %IfMerge93

IfMerge93:                                        ; preds = %WhileLoop84, %IfTrue88
  %AccessLoad94 = load i32, i32* %j, align 4
  %Add95 = add i32 %AccessLoad94, 1
  store i32 %Add95, i32* %j, align 4
  br label %WhileCond80

WhileMerge96:                                     ; preds = %WhileCond80
  %countTriples = alloca i32, align 4
  store i32 0, i32* %countTriples, align 4
  %a2 = alloca i32, align 4
  store i32 1, i32* %a2, align 4
  br label %WhileCond97

WhileCond97:                                      ; preds = %WhileMerge129, %WhileMerge96
  %AccessLoad98 = load i32, i32* %a2, align 4
  %LE100 = icmp sle i32 %AccessLoad98, 20
  br i1 %LE100, label %WhileLoop101, label %WhileMerge132

WhileLoop101:                                     ; preds = %WhileCond97
  %b2 = alloca i32, align 4
  store i32 1, i32* %b2, align 4
  br label %WhileCond102

WhileCond102:                                     ; preds = %WhileMerge126, %WhileLoop101
  %AccessLoad103 = load i32, i32* %b2, align 4
  %LE105 = icmp sle i32 %AccessLoad103, 20
  br i1 %LE105, label %WhileLoop106, label %WhileMerge129

WhileLoop106:                                     ; preds = %WhileCond102
  %c2 = alloca i32, align 4
  store i32 1, i32* %c2, align 4
  br label %WhileCond107

WhileCond107:                                     ; preds = %IfMerge123, %WhileLoop106
  %AccessLoad108 = load i32, i32* %c2, align 4
  %LE110 = icmp sle i32 %AccessLoad108, 20
  br i1 %LE110, label %WhileLoop111, label %WhileMerge126

WhileLoop111:                                     ; preds = %WhileCond107
  %AccessLoad112 = load i32, i32* %a2, align 4
  %AccessLoad113 = load i32, i32* %b2, align 4
  %Add114 = add i32 %AccessLoad112, %AccessLoad113
  %AccessLoad115 = load i32, i32* %c2, align 4
  %Add116 = add i32 %Add114, %AccessLoad115
  %LE118 = icmp sle i32 %Add116, 20
  br i1 %LE118, label %IfTrue119, label %IfMerge123

IfTrue119:                                        ; preds = %WhileLoop111
  %AccessLoad120 = load i32, i32* %countTriples, align 4
  %Add121 = add i32 %AccessLoad120, 1
  store i32 %Add121, i32* %countTriples, align 4
  br label %IfMerge123

IfMerge123:                                       ; preds = %WhileLoop111, %IfTrue119
  %AccessLoad124 = load i32, i32* %c2, align 4
  %Add125 = add i32 %AccessLoad124, 1
  store i32 %Add125, i32* %c2, align 4
  br label %WhileCond107

WhileMerge126:                                    ; preds = %WhileCond107
  %AccessLoad127 = load i32, i32* %b2, align 4
  %Add128 = add i32 %AccessLoad127, 1
  store i32 %Add128, i32* %b2, align 4
  br label %WhileCond102

WhileMerge129:                                    ; preds = %WhileCond102
  %AccessLoad130 = load i32, i32* %a2, align 4
  %Add131 = add i32 %AccessLoad130, 1
  store i32 %Add131, i32* %a2, align 4
  br label %WhileCond97

WhileMerge132:                                    ; preds = %WhileCond97
  %n2 = alloca i32, align 4
  store i32 2310, i32* %n2, align 4
  %factor = alloca i32, align 4
  store i32 2, i32* %factor, align 4
  %pfCount = alloca i32, align 4
  store i32 0, i32* %pfCount, align 4
  br label %WhileCond133

WhileCond133:                                     ; preds = %IfTrue140, %IfFalse146, %WhileMerge132
  %AccessLoad134 = load i32, i32* %n2, align 4
  %GT = icmp sgt i32 %AccessLoad134, 1
  br i1 %GT, label %WhileLoop135, label %WhileMerge150

WhileLoop135:                                     ; preds = %WhileCond133
  %AccessLoad136 = load i32, i32* %n2, align 4
  %AccessLoad137 = load i32, i32* %factor, align 4
  %Mod138 = srem i32 %AccessLoad136, %AccessLoad137
  %Eq139 = icmp eq i32 %Mod138, 0
  br i1 %Eq139, label %IfTrue140, label %IfFalse146

IfTrue140:                                        ; preds = %WhileLoop135
  %AccessLoad141 = load i32, i32* %pfCount, align 4
  %Add142 = add i32 %AccessLoad141, 1
  store i32 %Add142, i32* %pfCount, align 4
  %AccessLoad143 = load i32, i32* %n2, align 4
  %AccessLoad144 = load i32, i32* %factor, align 4
  %Div145 = sdiv i32 %AccessLoad143, %AccessLoad144
  store i32 %Div145, i32* %n2, align 4
  br label %WhileCond133

IfFalse146:                                       ; preds = %WhileLoop135
  %AccessLoad147 = load i32, i32* %factor, align 4
  %Add148 = add i32 %AccessLoad147, 1
  store i32 %Add148, i32* %factor, align 4
  br label %WhileCond133

WhileMerge150:                                    ; preds = %WhileCond133
  %base2 = alloca i32, align 4
  store i32 3, i32* %base2, align 4
  %exp2 = alloca i32, align 4
  store i32 13, i32* %exp2, align 4
  %power = alloca i32, align 4
  store i32 1, i32* %power, align 4
  br label %WhileCond151

WhileCond151:                                     ; preds = %IfMerge163, %WhileMerge150
  %AccessLoad152 = load i32, i32* %exp2, align 4
  %GT153 = icmp sgt i32 %AccessLoad152, 0
  br i1 %GT153, label %WhileLoop154, label %WhileMerge169

WhileLoop154:                                     ; preds = %WhileCond151
  %AccessLoad155 = load i32, i32* %exp2, align 4
  %Mod156 = srem i32 %AccessLoad155, 2
  %Neq157 = icmp ne i32 %Mod156, 0
  br i1 %Neq157, label %IfTrue158, label %IfMerge163

IfTrue158:                                        ; preds = %WhileLoop154
  %AccessLoad159 = load i32, i32* %power, align 4
  %AccessLoad160 = load i32, i32* %base2, align 4
  %Mul161 = mul i32 %AccessLoad159, %AccessLoad160
  store i32 %Mul161, i32* %power, align 4
  br label %IfMerge163

IfMerge163:                                       ; preds = %WhileLoop154, %IfTrue158
  %AccessLoad164 = load i32, i32* %base2, align 4
  %AccessLoad165 = load i32, i32* %base2, align 4
  %Mul166 = mul i32 %AccessLoad164, %AccessLoad165
  store i32 %Mul166, i32* %base2, align 4
  %AccessLoad167 = load i32, i32* %exp2, align 4
  %Div168 = sdiv i32 %AccessLoad167, 2
  store i32 %Div168, i32* %exp2, align 4
  br label %WhileCond151

WhileMerge169:                                    ; preds = %WhileCond151
  %computed = alloca i32, align 4
  store i32 0, i32* %computed, align 4
  %AccessLoad170 = load i32, i32* %power, align 4
  %Mod171 = srem i32 %AccessLoad170, 3
  %Eq172 = icmp eq i32 %Mod171, 0
  br i1 %Eq172, label %IfTrue173, label %IfFalse189

IfTrue173:                                        ; preds = %WhileMerge169
  %AccessLoad174 = load i32, i32* %power, align 4
  %Div175 = sdiv i32 %AccessLoad174, 3
  %AccessLoad176 = load i32, i32* %pfCount, align 4
  %Add177 = add i32 %Div175, %AccessLoad176
  store i32 %Add177, i32* %computed, align 4
  %AccessLoad178 = load i32, i32* %computed, align 4
  %AccessLoad179 = load i32, i32* %sumSquares, align 4
  %GT180 = icmp sgt i32 %AccessLoad178, %AccessLoad179
  br i1 %GT180, label %IfTrue181, label %IfFalse184

IfTrue181:                                        ; preds = %IfTrue173
  %AccessLoad182 = load i32, i32* %computed, align 4
  %AccessLoad183 = load i32, i32* %sumSquares, align 4
  %Sub = sub i32 %AccessLoad182, %AccessLoad183
  store i32 %Sub, i32* %computed, align 4
  br label %IfMerge206

IfFalse184:                                       ; preds = %IfTrue173
  %AccessLoad185 = load i32, i32* %computed, align 4
  %AccessLoad186 = load i32, i32* %oddProd, align 4
  %Add187 = add i32 %AccessLoad185, %AccessLoad186
  store i32 %Add187, i32* %computed, align 4
  br label %IfMerge206

IfFalse189:                                       ; preds = %WhileMerge169
  %AccessLoad190 = load i32, i32* %power, align 4
  %Mod191 = srem i32 %AccessLoad190, 5
  %Eq192 = icmp eq i32 %Mod191, 0
  br i1 %Eq192, label %IfTrue193, label %IfFalse199

IfTrue193:                                        ; preds = %IfFalse189
  %AccessLoad194 = load i32, i32* %power, align 4
  %Mul196 = mul i32 %AccessLoad194, 20
  %AccessLoad197 = load i32, i32* %oddProd, align 4
  %Sub198 = sub i32 %Mul196, %AccessLoad197
  store i32 %Sub198, i32* %computed, align 4
  br label %IfMerge206

IfFalse199:                                       ; preds = %IfFalse189
  %AccessLoad200 = load i32, i32* %pfCount, align 4
  %Mul202 = mul i32 %AccessLoad200, 20
  %AccessLoad203 = load i32, i32* %power, align 4
  %Add204 = add i32 %Mul202, %AccessLoad203
  store i32 %Add204, i32* %computed, align 4
  br label %IfMerge206

IfMerge206:                                       ; preds = %IfTrue193, %IfFalse199, %IfTrue181, %IfFalse184
  %result = alloca i32, align 4
  %AccessLoad207 = load i32, i32* %prime_sum, align 4
  %AccessLoad208 = load i32, i32* %gcd, align 4
  %Add209 = add i32 %AccessLoad207, %AccessLoad208
  %AccessLoad210 = load i32, i32* %lcm, align 4
  %Add211 = add i32 %Add209, %AccessLoad210
  %AccessLoad212 = load i32, i32* %factorial, align 4
  %Add213 = add i32 %Add211, %AccessLoad212
  %AccessLoad214 = load i32, i32* %steps, align 4
  %Add215 = add i32 %Add213, %AccessLoad214
  %AccessLoad216 = load i32, i32* %sumSquares, align 4
  %Add217 = add i32 %Add215, %AccessLoad216
  %AccessLoad218 = load i32, i32* %oddProd, align 4
  %Add219 = add i32 %Add217, %AccessLoad218
  %AccessLoad220 = load i32, i32* %countTriples, align 4
  %Add221 = add i32 %Add219, %AccessLoad220
  %AccessLoad222 = load i32, i32* %pfCount, align 4
  %Add223 = add i32 %Add221, %AccessLoad222
  %AccessLoad224 = load i32, i32* %power, align 4
  %Add225 = add i32 %Add223, %AccessLoad224
  %AccessLoad226 = load i32, i32* %computed, align 4
  %Add227 = add i32 %Add225, %AccessLoad226
  store i32 %Add227, i32* %result, align 4
  %AccessLoad228 = load i32, i32* %result, align 4
  ret i32 %AccessLoad228
}
