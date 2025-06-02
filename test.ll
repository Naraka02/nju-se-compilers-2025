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
  %result = alloca i32, align 4
  %AccessLoad97 = load i32, i32* %prime_sum, align 4
  %AccessLoad98 = load i32, i32* %gcd, align 4
  %Add99 = add i32 %AccessLoad97, %AccessLoad98
  %AccessLoad100 = load i32, i32* %lcm, align 4
  %Add101 = add i32 %Add99, %AccessLoad100
  %AccessLoad102 = load i32, i32* %factorial, align 4
  %Add103 = add i32 %Add101, %AccessLoad102
  %AccessLoad104 = load i32, i32* %steps, align 4
  %Add105 = add i32 %Add103, %AccessLoad104
  %AccessLoad106 = load i32, i32* %sumSquares, align 4
  %Add107 = add i32 %Add105, %AccessLoad106
  %AccessLoad108 = load i32, i32* %oddProd, align 4
  %Add109 = add i32 %Add107, %AccessLoad108
  store i32 %Add109, i32* %result, align 4
  %AccessLoad110 = load i32, i32* %result, align 4
  ret i32 %AccessLoad110
}
