; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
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
  br label %WhileCond28

WhileCond28:                                      ; preds = %mainEntry, %IfMerge43
  %AccessLoad29 = load i32, i32* %fib_count, align 4
  %LT30 = icmp slt i32 %AccessLoad29, 15
  br i1 %LT30, label %WhileLoop31, label %WhileCond52

WhileLoop31:                                      ; preds = %WhileCond28
  %AccessLoad32 = load i32, i32* %fib_a, align 4
  %Mod33 = srem i32 %AccessLoad32, 2
  %Eq34 = icmp eq i32 %Mod33, 0
  br i1 %Eq34, label %IfTrue35, label %IfFalse39

IfTrue35:                                         ; preds = %WhileLoop31
  %AccessLoad36 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad37 = load i32, i32* %fib_a, align 4
  %Add38 = add i32 %AccessLoad36, %AccessLoad37
  store i32 %Add38, i32* %even_fib_sum, align 4
  br label %IfMerge43

IfFalse39:                                        ; preds = %WhileLoop31
  %AccessLoad40 = load i32, i32* %even_fib_sum, align 4
  %AccessLoad41 = load i32, i32* %fib_a, align 4
  %Div = sdiv i32 %AccessLoad41, 2
  %Sub42 = sub i32 %AccessLoad40, %Div
  store i32 %Sub42, i32* %even_fib_sum, align 4
  br label %IfMerge43

IfMerge43:                                        ; preds = %IfFalse39, %IfTrue35
  %AccessLoad44 = load i32, i32* %fib_a, align 4
  %AccessLoad45 = load i32, i32* %fib_b, align 4
  %Add46 = add i32 %AccessLoad44, %AccessLoad45
  store i32 %Add46, i32* %fib_temp, align 4
  %AccessLoad47 = load i32, i32* %fib_b, align 4
  store i32 %AccessLoad47, i32* %fib_a, align 4
  %AccessLoad48 = load i32, i32* %fib_temp, align 4
  store i32 %AccessLoad48, i32* %fib_b, align 4
  %AccessLoad49 = load i32, i32* %fib_count, align 4
  %Add50 = add i32 %AccessLoad49, 1
  store i32 %Add50, i32* %fib_count, align 4
  br label %WhileCond28

WhileCond52:                                      ; preds = %IfTrue63, %IfFalse66, %WhileCond28
  %AccessLoad53 = load i32, i32* %fact_counter, align 4
  %LE55 = icmp sle i32 %AccessLoad53, 5
  br i1 %LE55, label %WhileLoop56, label %WhileMerge70

WhileLoop56:                                      ; preds = %WhileCond52
  %AccessLoad57 = load i32, i32* %factorial, align 4
  %AccessLoad58 = load i32, i32* %fact_counter, align 4
  %Mul59 = mul i32 %AccessLoad57, %AccessLoad58
  store i32 %Mul59, i32* %factorial, align 4
  %AccessLoad60 = load i32, i32* %fact_counter, align 4
  %Mod61 = srem i32 %AccessLoad60, 2
  %Eq62 = icmp eq i32 %Mod61, 0
  br i1 %Eq62, label %IfTrue63, label %IfFalse66

IfTrue63:                                         ; preds = %WhileLoop56
  %AccessLoad64 = load i32, i32* %fact_counter, align 4
  %Add65 = add i32 %AccessLoad64, 2
  store i32 %Add65, i32* %fact_counter, align 4
  br label %WhileCond52

IfFalse66:                                        ; preds = %WhileLoop56
  %AccessLoad67 = load i32, i32* %fact_counter, align 4
  %Add68 = add i32 %AccessLoad67, 1
  store i32 %Add68, i32* %fact_counter, align 4
  br label %WhileCond52

WhileMerge70:                                     ; preds = %WhileCond52
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  %AccessLoad72 = load i32, i32* %even_fib_sum, align 4
  %GT73 = icmp sgt i32 0, %AccessLoad72
  br i1 %GT73, label %IfTrue74, label %IfFalse78

IfTrue74:                                         ; preds = %WhileMerge70
  %AccessLoad75 = load i32, i32* %factorial, align 4
  %Sub77 = sub i32 %AccessLoad75, 0
  store i32 %Sub77, i32* %final_result, align 4
  br label %WhileCond91

IfFalse78:                                        ; preds = %WhileMerge70
  %AccessLoad80 = load i32, i32* %even_fib_sum, align 4
  %LT81 = icmp slt i32 0, %AccessLoad80
  br i1 %LT81, label %IfTrue82, label %IfFalse86

IfTrue82:                                         ; preds = %IfFalse78
  %AccessLoad83 = load i32, i32* %factorial, align 4
  %Add85 = add i32 %AccessLoad83, 0
  store i32 %Add85, i32* %final_result, align 4
  br label %WhileCond91

IfFalse86:                                        ; preds = %IfFalse78
  store i32 0, i32* %final_result, align 4
  br label %WhileCond91

WhileCond91:                                      ; preds = %IfTrue98, %IfFalse108, %IfTrue105, %IfTrue74, %IfFalse86, %IfTrue82
  %AccessLoad92 = load i32, i32* %final_result, align 4
  %GT93 = icmp sgt i32 %AccessLoad92, 0
  br i1 %GT93, label %WhileLoop94, label %WhileMerge113

WhileLoop94:                                      ; preds = %WhileCond91
  %AccessLoad95 = load i32, i32* %final_result, align 4
  %Mod96 = srem i32 %AccessLoad95, 3
  %Eq97 = icmp eq i32 %Mod96, 0
  br i1 %Eq97, label %IfTrue98, label %IfFalse101

IfTrue98:                                         ; preds = %WhileLoop94
  %AccessLoad99 = load i32, i32* %final_result, align 4
  %Div100 = sdiv i32 %AccessLoad99, 2
  store i32 %Div100, i32* %final_result, align 4
  br label %WhileCond91

IfFalse101:                                       ; preds = %WhileLoop94
  %AccessLoad102 = load i32, i32* %final_result, align 4
  %Mod103 = srem i32 %AccessLoad102, 4
  %Eq104 = icmp eq i32 %Mod103, 1
  br i1 %Eq104, label %IfTrue105, label %IfFalse108

IfTrue105:                                        ; preds = %IfFalse101
  %AccessLoad106 = load i32, i32* %final_result, align 4
  %Sub107 = sub i32 %AccessLoad106, 5
  store i32 %Sub107, i32* %final_result, align 4
  br label %WhileCond91

IfFalse108:                                       ; preds = %IfFalse101
  %AccessLoad109 = load i32, i32* %final_result, align 4
  %Sub110 = sub i32 %AccessLoad109, 1
  store i32 %Sub110, i32* %final_result, align 4
  br label %WhileCond91

WhileMerge113:                                    ; preds = %WhileCond91
  %AccessLoad114 = load i32, i32* %final_result, align 4
  ret i32 %AccessLoad114
}
