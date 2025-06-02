; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %prime_counter = alloca i32, align 4
  store i32 0, i32* %prime_counter, align 4
  %current_num = alloca i32, align 4
  store i32 2, i32* %current_num, align 4
  %total_primes = alloca i32, align 4
  store i32 0, i32* %total_primes, align 4
  %fib_a = alloca i32, align 4
  store i32 0, i32* %fib_a, align 4
  %fib_b = alloca i32, align 4
  store i32 1, i32* %fib_b, align 4
  %fib_temp = alloca i32, align 4
  store i32 0, i32* %fib_temp, align 4
  %fib_count = alloca i32, align 4
  store i32 1, i32* %fib_count, align 4
  %even_fib_sum = alloca i32, align 4
  store i32 0, i32* %even_fib_sum, align 4
  %factorial = alloca i32, align 4
  store i32 1, i32* %factorial, align 4
  %fact_counter = alloca i32, align 4
  store i32 1, i32* %fact_counter, align 4
  %triangular = alloca i32, align 4
  store i32 0, i32* %triangular, align 4
  %tri_count = alloca i32, align 4
  store i32 1, i32* %tri_count, align 4
  %power = alloca i32, align 4
  store i32 1, i32* %power, align 4
  %pow_count = alloca i32, align 4
  store i32 1, i32* %pow_count, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %IfMerge32, %mainEntry
  %AccessLoad = load i32, i32* %current_num, align 4
  %LT = icmp slt i32 %AccessLoad, 50
  br i1 %LT, label %WhileLoop, label %WhileMerge35

WhileLoop:                                        ; preds = %WhileCond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  %divisor = alloca i32, align 4
  store i32 2, i32* %divisor, align 4
  br label %WhileCond2

WhileCond2:                                       ; preds = %IfMerge, %WhileLoop
  %AccessLoad3 = load i32, i32* %divisor, align 4
  %AccessLoad4 = load i32, i32* %divisor, align 4
  %Mul = mul i32 %AccessLoad3, %AccessLoad4
  %AccessLoad5 = load i32, i32* %current_num, align 4
  %LE = icmp sle i32 %Mul, %AccessLoad5
  br i1 %LE, label %WhileLoop6, label %WhileMerge

WhileLoop6:                                       ; preds = %WhileCond2
  %AccessLoad7 = load i32, i32* %current_num, align 4
  %AccessLoad8 = load i32, i32* %divisor, align 4
  %Mod = srem i32 %AccessLoad7, %AccessLoad8
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop6
  store i32 0, i32* %is_prime, align 4
  %AccessLoad9 = load i32, i32* %current_num, align 4
  %Add = add i32 %AccessLoad9, 1
  store i32 %Add, i32* %divisor, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop6
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad10 = load i32, i32* %divisor, align 4
  %Add11 = add i32 %AccessLoad10, 1
  store i32 %Add11, i32* %divisor, align 4
  br label %WhileCond2

WhileMerge:                                       ; preds = %WhileCond2
  %AccessLoad12 = load i32, i32* %is_prime, align 4
  %Eq13 = icmp eq i32 %AccessLoad12, 1
  br i1 %Eq13, label %IfTrue14, label %IfFalse24

IfTrue14:                                         ; preds = %WhileMerge
  %AccessLoad15 = load i32, i32* %total_primes, align 4
  %AccessLoad16 = load i32, i32* %current_num, align 4
  %Add17 = add i32 %AccessLoad15, %AccessLoad16
  store i32 %Add17, i32* %total_primes, align 4
  %AccessLoad18 = load i32, i32* %current_num, align 4
  %GT = icmp sgt i32 %AccessLoad18, 20
  br i1 %GT, label %IfTrue19, label %IfFalse22

IfTrue19:                                         ; preds = %IfTrue14
  %AccessLoad20 = load i32, i32* %prime_counter, align 4
  %Add21 = add i32 %AccessLoad20, 1
  store i32 %Add21, i32* %prime_counter, align 4
  br label %IfMerge23

IfFalse22:                                        ; preds = %IfTrue14
  br label %IfMerge23

IfMerge23:                                        ; preds = %IfFalse22, %IfTrue19
  br label %IfMerge32

IfFalse24:                                        ; preds = %WhileMerge
  %AccessLoad25 = load i32, i32* %current_num, align 4
  %Mod26 = srem i32 %AccessLoad25, 3
  %Eq27 = icmp eq i32 %Mod26, 0
  br i1 %Eq27, label %IfTrue28, label %IfFalse30

IfTrue28:                                         ; preds = %IfFalse24
  %AccessLoad29 = load i32, i32* %prime_counter, align 4
  %Sub = sub i32 %AccessLoad29, 1
  store i32 %Sub, i32* %prime_counter, align 4
  br label %IfMerge31

IfFalse30:                                        ; preds = %IfFalse24
  br label %IfMerge31

IfMerge31:                                        ; preds = %IfFalse30, %IfTrue28
  br label %IfMerge32

IfMerge32:                                        ; preds = %IfMerge31, %IfMerge23
  %AccessLoad33 = load i32, i32* %current_num, align 4
  %Add34 = add i32 %AccessLoad33, 1
  store i32 %Add34, i32* %current_num, align 4
  br label %WhileCond

WhileMerge35:                                     ; preds = %WhileCond
  br label %WhileCond36

WhileCond36:                                      ; preds = %IfMerge61, %WhileMerge35
  %AccessLoad37 = load i32, i32* %fib_count, align 4
  %LT38 = icmp slt i32 %AccessLoad37, 10
  br i1 %LT38, label %WhileLoop39, label %WhileMerge69

WhileLoop39:                                      ; preds = %WhileCond36
  %AccessLoad40 = load i32, i32* %fib_a, align 4
  %Mod41 = srem i32 %AccessLoad40, 2
  %Eq42 = icmp eq i32 %Mod41, 0
  br i1 %Eq42, label %IfTrue43, label %IfFalse47

IfTrue43:                                         ; preds = %WhileLoop39
  %AccessLoad44 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad45 = load i32, i32* %fib_a, align 4
  %Add46 = add i32 %AccessLoad44, %AccessLoad45
  store i32 %Add46, i32* %even_fib_sum, align 4
  br label %IfMerge61

IfFalse47:                                        ; preds = %WhileLoop39
  %AccessLoad48 = load i32, i32* %fib_count, align 4
  %Mod49 = srem i32 %AccessLoad48, 2
  %Eq50 = icmp eq i32 %Mod49, 0
  br i1 %Eq50, label %IfTrue51, label %IfFalse55

IfTrue51:                                         ; preds = %IfFalse47
  %AccessLoad52 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad53 = load i32, i32* %fib_a, align 4
  %Div = sdiv i32 %AccessLoad53, 3
  %Sub54 = sub i32 %AccessLoad52, %Div
  store i32 %Sub54, i32* %even_fib_sum, align 4
  br label %IfMerge60

IfFalse55:                                        ; preds = %IfFalse47
  %AccessLoad56 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad57 = load i32, i32* %fib_a, align 4
  %Mod58 = srem i32 %AccessLoad57, 5
  %Sub59 = sub i32 %AccessLoad56, %Mod58
  store i32 %Sub59, i32* %even_fib_sum, align 4
  br label %IfMerge60

IfMerge60:                                        ; preds = %IfFalse55, %IfTrue51
  br label %IfMerge61

IfMerge61:                                        ; preds = %IfMerge60, %IfTrue43
  %AccessLoad62 = load i32, i32* %fib_a, align 4
  %AccessLoad63 = load i32, i32* %fib_b, align 4
  %Add64 = add i32 %AccessLoad62, %AccessLoad63
  store i32 %Add64, i32* %fib_temp, align 4
  %AccessLoad65 = load i32, i32* %fib_b, align 4
  store i32 %AccessLoad65, i32* %fib_a, align 4
  %AccessLoad66 = load i32, i32* %fib_temp, align 4
  store i32 %AccessLoad66, i32* %fib_b, align 4
  %AccessLoad67 = load i32, i32* %fib_count, align 4
  %Add68 = add i32 %AccessLoad67, 1
  store i32 %Add68, i32* %fib_count, align 4
  br label %WhileCond36

WhileMerge69:                                     ; preds = %WhileCond36
  br label %WhileCond70

WhileCond70:                                      ; preds = %IfMerge95, %WhileMerge69
  %AccessLoad71 = load i32, i32* %fact_counter, align 4
  %LE73 = icmp sle i32 %AccessLoad71, 10
  br i1 %LE73, label %WhileLoop74, label %WhileMerge96

WhileLoop74:                                      ; preds = %WhileCond70
  %AccessLoad75 = load i32, i32* %factorial, align 4
  %AccessLoad76 = load i32, i32* %fact_counter, align 4
  %Mul77 = mul i32 %AccessLoad75, %AccessLoad76
  store i32 %Mul77, i32* %factorial, align 4
  %AccessLoad78 = load i32, i32* %fact_counter, align 4
  %Mod79 = srem i32 %AccessLoad78, 2
  %Eq80 = icmp eq i32 %Mod79, 1
  br i1 %Eq80, label %IfTrue81, label %IfFalse85

IfTrue81:                                         ; preds = %WhileLoop74
  %AccessLoad82 = load i32, i32* %factorial, align 4
  %AccessLoad83 = load i32, i32* %fact_counter, align 4
  %Add84 = add i32 %AccessLoad82, %AccessLoad83
  store i32 %Add84, i32* %factorial, align 4
  br label %IfMerge86

IfFalse85:                                        ; preds = %WhileLoop74
  br label %IfMerge86

IfMerge86:                                        ; preds = %IfFalse85, %IfTrue81
  %AccessLoad87 = load i32, i32* %fact_counter, align 4
  %LT88 = icmp slt i32 %AccessLoad87, 5
  br i1 %LT88, label %IfTrue89, label %IfFalse92

IfTrue89:                                         ; preds = %IfMerge86
  %AccessLoad90 = load i32, i32* %fact_counter, align 4
  %Add91 = add i32 %AccessLoad90, 1
  store i32 %Add91, i32* %fact_counter, align 4
  br label %IfMerge95

IfFalse92:                                        ; preds = %IfMerge86
  %AccessLoad93 = load i32, i32* %fact_counter, align 4
  %Add94 = add i32 %AccessLoad93, 2
  store i32 %Add94, i32* %fact_counter, align 4
  br label %IfMerge95

IfMerge95:                                        ; preds = %IfFalse92, %IfTrue89
  br label %WhileCond70

WhileMerge96:                                     ; preds = %WhileCond70
  br label %WhileCond97

WhileCond97:                                      ; preds = %IfMerge113, %WhileMerge96
  %AccessLoad98 = load i32, i32* %tri_count, align 4
  %LE99 = icmp sle i32 %AccessLoad98, 15
  br i1 %LE99, label %WhileLoop100, label %WhileMerge114

WhileLoop100:                                     ; preds = %WhileCond97
  %AccessLoad101 = load i32, i32* %triangular, align 4
  %AccessLoad102 = load i32, i32* %tri_count, align 4
  %Add103 = add i32 %AccessLoad101, %AccessLoad102
  store i32 %Add103, i32* %triangular, align 4
  %AccessLoad104 = load i32, i32* %triangular, align 4
  %Mod105 = srem i32 %AccessLoad104, 5
  %Eq106 = icmp eq i32 %Mod105, 0
  br i1 %Eq106, label %IfTrue107, label %IfFalse110

IfTrue107:                                        ; preds = %WhileLoop100
  %AccessLoad108 = load i32, i32* %tri_count, align 4
  %Add109 = add i32 %AccessLoad108, 3
  store i32 %Add109, i32* %tri_count, align 4
  br label %IfMerge113

IfFalse110:                                       ; preds = %WhileLoop100
  %AccessLoad111 = load i32, i32* %tri_count, align 4
  %Add112 = add i32 %AccessLoad111, 1
  store i32 %Add112, i32* %tri_count, align 4
  br label %IfMerge113

IfMerge113:                                       ; preds = %IfFalse110, %IfTrue107
  br label %WhileCond97

WhileMerge114:                                    ; preds = %WhileCond97
  br label %WhileCond115

WhileCond115:                                     ; preds = %IfMerge131, %WhileMerge114
  %AccessLoad116 = load i32, i32* %pow_count, align 4
  %LE118 = icmp sle i32 %AccessLoad116, 10
  br i1 %LE118, label %WhileLoop119, label %WhileMerge132

WhileLoop119:                                     ; preds = %WhileCond115
  %AccessLoad120 = load i32, i32* %power, align 4
  %Mul122 = mul i32 %AccessLoad120, 2
  store i32 %Mul122, i32* %power, align 4
  %AccessLoad123 = load i32, i32* %pow_count, align 4
  %LT124 = icmp slt i32 %AccessLoad123, 3
  br i1 %LT124, label %IfTrue125, label %IfFalse128

IfTrue125:                                        ; preds = %WhileLoop119
  %AccessLoad126 = load i32, i32* %pow_count, align 4
  %Add127 = add i32 %AccessLoad126, 1
  store i32 %Add127, i32* %pow_count, align 4
  br label %IfMerge131

IfFalse128:                                       ; preds = %WhileLoop119
  %AccessLoad129 = load i32, i32* %pow_count, align 4
  %Add130 = add i32 %AccessLoad129, 2
  store i32 %Add130, i32* %pow_count, align 4
  br label %IfMerge131

IfMerge131:                                       ; preds = %IfFalse128, %IfTrue125
  br label %WhileCond115

WhileMerge132:                                    ; preds = %WhileCond115
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %AccessLoad133 = load i32, i32* %total_primes, align 4
  %AccessLoad134 = load i32, i32* %even_fib_sum, align 4
  %GT135 = icmp sgt i32 %AccessLoad133, %AccessLoad134
  br i1 %GT135, label %IfTrue136, label %IfFalse149

IfTrue136:                                        ; preds = %WhileMerge132
  %AccessLoad137 = load i32, i32* %factorial, align 4
  %AccessLoad138 = load i32, i32* %triangular, align 4
  %GT139 = icmp sgt i32 %AccessLoad137, %AccessLoad138
  br i1 %GT139, label %IfTrue140, label %IfFalse144

IfTrue140:                                        ; preds = %IfTrue136
  %AccessLoad141 = load i32, i32* %factorial, align 4
  %AccessLoad142 = load i32, i32* %prime_counter, align 4
  %Sub143 = sub i32 %AccessLoad141, %AccessLoad142
  store i32 %Sub143, i32* %final_result, align 4
  br label %IfMerge148

IfFalse144:                                       ; preds = %IfTrue136
  %AccessLoad145 = load i32, i32* %triangular, align 4
  %AccessLoad146 = load i32, i32* %prime_counter, align 4
  %Add147 = add i32 %AccessLoad145, %AccessLoad146
  store i32 %Add147, i32* %final_result, align 4
  br label %IfMerge148

IfMerge148:                                       ; preds = %IfFalse144, %IfTrue140
  br label %IfMerge182

IfFalse149:                                       ; preds = %WhileMerge132
  %AccessLoad150 = load i32, i32* %total_primes, align 4
  %AccessLoad151 = load i32, i32* %even_fib_sum, align 4
  %LT152 = icmp slt i32 %AccessLoad150, %AccessLoad151
  br i1 %LT152, label %IfTrue153, label %IfFalse166

IfTrue153:                                        ; preds = %IfFalse149
  %AccessLoad154 = load i32, i32* %power, align 4
  %AccessLoad155 = load i32, i32* %factorial, align 4
  %LT156 = icmp slt i32 %AccessLoad154, %AccessLoad155
  br i1 %LT156, label %IfTrue157, label %IfFalse161

IfTrue157:                                        ; preds = %IfTrue153
  %AccessLoad158 = load i32, i32* %factorial, align 4
  %AccessLoad159 = load i32, i32* %prime_counter, align 4
  %Add160 = add i32 %AccessLoad158, %AccessLoad159
  store i32 %Add160, i32* %final_result, align 4
  br label %IfMerge165

IfFalse161:                                       ; preds = %IfTrue153
  %AccessLoad162 = load i32, i32* %power, align 4
  %AccessLoad163 = load i32, i32* %prime_counter, align 4
  %Sub164 = sub i32 %AccessLoad162, %AccessLoad163
  store i32 %Sub164, i32* %final_result, align 4
  br label %IfMerge165

IfMerge165:                                       ; preds = %IfFalse161, %IfTrue157
  br label %IfMerge181

IfFalse166:                                       ; preds = %IfFalse149
  %AccessLoad167 = load i32, i32* %triangular, align 4
  %Mod168 = srem i32 %AccessLoad167, 2
  %Eq169 = icmp eq i32 %Mod168, 0
  br i1 %Eq169, label %IfTrue170, label %IfFalse175

IfTrue170:                                        ; preds = %IfFalse166
  %AccessLoad171 = load i32, i32* %prime_counter, align 4
  %Mul172 = mul i32 %AccessLoad171, 2
  %AccessLoad173 = load i32, i32* %triangular, align 4
  %Add174 = add i32 %Mul172, %AccessLoad173
  store i32 %Add174, i32* %final_result, align 4
  br label %IfMerge180

IfFalse175:                                       ; preds = %IfFalse166
  %AccessLoad176 = load i32, i32* %prime_counter, align 4
  %Mul177 = mul i32 %AccessLoad176, 3
  %AccessLoad178 = load i32, i32* %triangular, align 4
  %Sub179 = sub i32 %Mul177, %AccessLoad178
  store i32 %Sub179, i32* %final_result, align 4
  br label %IfMerge180

IfMerge180:                                       ; preds = %IfFalse175, %IfTrue170
  br label %IfMerge181

IfMerge181:                                       ; preds = %IfMerge180, %IfMerge165
  br label %IfMerge182

IfMerge182:                                       ; preds = %IfMerge181, %IfMerge148
  br label %WhileCond183

WhileCond183:                                     ; preds = %IfMerge212, %IfMerge182
  %AccessLoad184 = load i32, i32* %final_result, align 4
  %GT185 = icmp sgt i32 %AccessLoad184, 0
  br i1 %GT185, label %WhileLoop186, label %WhileMerge213

WhileLoop186:                                     ; preds = %WhileCond183
  %AccessLoad187 = load i32, i32* %final_result, align 4
  %Mod188 = srem i32 %AccessLoad187, 5
  %Eq189 = icmp eq i32 %Mod188, 0
  br i1 %Eq189, label %IfTrue190, label %IfFalse193

IfTrue190:                                        ; preds = %WhileLoop186
  %AccessLoad191 = load i32, i32* %final_result, align 4
  %Div192 = sdiv i32 %AccessLoad191, 3
  store i32 %Div192, i32* %final_result, align 4
  br label %IfMerge212

IfFalse193:                                       ; preds = %WhileLoop186
  %AccessLoad194 = load i32, i32* %final_result, align 4
  %Mod195 = srem i32 %AccessLoad194, 4
  %Eq196 = icmp eq i32 %Mod195, 1
  br i1 %Eq196, label %IfTrue197, label %IfFalse200

IfTrue197:                                        ; preds = %IfFalse193
  %AccessLoad198 = load i32, i32* %final_result, align 4
  %Sub199 = sub i32 %AccessLoad198, 8
  store i32 %Sub199, i32* %final_result, align 4
  br label %IfMerge211

IfFalse200:                                       ; preds = %IfFalse193
  %AccessLoad201 = load i32, i32* %final_result, align 4
  %Mod202 = srem i32 %AccessLoad201, 3
  %Eq203 = icmp eq i32 %Mod202, 2
  br i1 %Eq203, label %IfTrue204, label %IfFalse207

IfTrue204:                                        ; preds = %IfFalse200
  %AccessLoad205 = load i32, i32* %final_result, align 4
  %Sub206 = sub i32 %AccessLoad205, 3
  store i32 %Sub206, i32* %final_result, align 4
  br label %IfMerge210

IfFalse207:                                       ; preds = %IfFalse200
  %AccessLoad208 = load i32, i32* %final_result, align 4
  %Sub209 = sub i32 %AccessLoad208, 1
  store i32 %Sub209, i32* %final_result, align 4
  br label %IfMerge210

IfMerge210:                                       ; preds = %IfFalse207, %IfTrue204
  br label %IfMerge211

IfMerge211:                                       ; preds = %IfMerge210, %IfTrue197
  br label %IfMerge212

IfMerge212:                                       ; preds = %IfMerge211, %IfTrue190
  br label %WhileCond183

WhileMerge213:                                    ; preds = %WhileCond183
  %AccessLoad214 = load i32, i32* %final_result, align 4
  ret i32 %AccessLoad214
}
