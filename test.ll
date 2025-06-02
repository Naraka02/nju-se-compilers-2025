; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %old_r = alloca i32, align 4
  store i32 48, i32* %old_r, align 4
  %r = alloca i32, align 4
  store i32 18, i32* %r, align 4
  %old_s = alloca i32, align 4
  store i32 1, i32* %old_s, align 4
  %s = alloca i32, align 4
  store i32 0, i32* %s, align 4
  %old_t = alloca i32, align 4
  store i32 0, i32* %old_t, align 4
  %t = alloca i32, align 4
  store i32 1, i32* %t, align 4
  br label %WhileCond

WhileCond:                                        ; preds = %WhileLoop, %mainEntry
  %AccessLoad2 = load i32, i32* %r, align 4
  %Neq = icmp ne i32 %AccessLoad2, 0
  br i1 %Neq, label %WhileLoop, label %WhileMerge

WhileLoop:                                        ; preds = %WhileCond
  %q = alloca i32, align 4
  %AccessLoad3 = load i32, i32* %old_r, align 4
  %AccessLoad4 = load i32, i32* %r, align 4
  %Div = sdiv i32 %AccessLoad3, %AccessLoad4
  store i32 %Div, i32* %q, align 4
  %tmp = alloca i32, align 4
  %AccessLoad5 = load i32, i32* %old_r, align 4
  %AccessLoad6 = load i32, i32* %q, align 4
  %AccessLoad7 = load i32, i32* %r, align 4
  %Mul = mul i32 %AccessLoad6, %AccessLoad7
  %Sub = sub i32 %AccessLoad5, %Mul
  store i32 %Sub, i32* %tmp, align 4
  %AccessLoad8 = load i32, i32* %r, align 4
  store i32 %AccessLoad8, i32* %old_r, align 4
  %AccessLoad9 = load i32, i32* %tmp, align 4
  store i32 %AccessLoad9, i32* %r, align 4
  %AccessLoad10 = load i32, i32* %old_s, align 4
  %AccessLoad11 = load i32, i32* %q, align 4
  %AccessLoad12 = load i32, i32* %s, align 4
  %Mul13 = mul i32 %AccessLoad11, %AccessLoad12
  %Sub14 = sub i32 %AccessLoad10, %Mul13
  store i32 %Sub14, i32* %tmp, align 4
  %AccessLoad15 = load i32, i32* %s, align 4
  store i32 %AccessLoad15, i32* %old_s, align 4
  %AccessLoad16 = load i32, i32* %tmp, align 4
  store i32 %AccessLoad16, i32* %s, align 4
  %AccessLoad17 = load i32, i32* %old_t, align 4
  %AccessLoad18 = load i32, i32* %q, align 4
  %AccessLoad19 = load i32, i32* %t, align 4
  %Mul20 = mul i32 %AccessLoad18, %AccessLoad19
  %Sub21 = sub i32 %AccessLoad17, %Mul20
  store i32 %Sub21, i32* %tmp, align 4
  %AccessLoad22 = load i32, i32* %t, align 4
  store i32 %AccessLoad22, i32* %old_t, align 4
  %AccessLoad23 = load i32, i32* %tmp, align 4
  store i32 %AccessLoad23, i32* %t, align 4
  br label %WhileCond

WhileMerge:                                       ; preds = %WhileCond
  %gcd = alloca i32, align 4
  %AccessLoad24 = load i32, i32* %old_r, align 4
  store i32 %AccessLoad24, i32* %gcd, align 4
  %f0 = alloca i32, align 4
  store i32 0, i32* %f0, align 4
  %f1 = alloca i32, align 4
  store i32 1, i32* %f1, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 2, i32* %i, align 4
  br label %WhileCond25

WhileCond25:                                      ; preds = %IfMerge, %WhileMerge
  %AccessLoad26 = load i32, i32* %i, align 4
  %LE = icmp sle i32 %AccessLoad26, 10
  br i1 %LE, label %WhileLoop27, label %WhileMerge41

WhileLoop27:                                      ; preds = %WhileCond25
  %fn = alloca i32, align 4
  %AccessLoad28 = load i32, i32* %f0, align 4
  %AccessLoad29 = load i32, i32* %f1, align 4
  %Add = add i32 %AccessLoad28, %AccessLoad29
  store i32 %Add, i32* %fn, align 4
  %AccessLoad30 = load i32, i32* %fn, align 4
  %Mod = srem i32 %AccessLoad30, 2
  %Eq = icmp eq i32 %Mod, 0
  br i1 %Eq, label %IfTrue, label %IfFalse

IfTrue:                                           ; preds = %WhileLoop27
  %AccessLoad31 = load i32, i32* %sum, align 4
  %AccessLoad32 = load i32, i32* %fn, align 4
  %Add33 = add i32 %AccessLoad31, %AccessLoad32
  store i32 %Add33, i32* %sum, align 4
  br label %IfMerge

IfFalse:                                          ; preds = %WhileLoop27
  %AccessLoad34 = load i32, i32* %sum, align 4
  %AccessLoad35 = load i32, i32* %fn, align 4
  %Sub36 = sub i32 %AccessLoad34, %AccessLoad35
  store i32 %Sub36, i32* %sum, align 4
  br label %IfMerge

IfMerge:                                          ; preds = %IfFalse, %IfTrue
  %AccessLoad37 = load i32, i32* %f1, align 4
  store i32 %AccessLoad37, i32* %f0, align 4
  %AccessLoad38 = load i32, i32* %fn, align 4
  store i32 %AccessLoad38, i32* %f1, align 4
  %AccessLoad39 = load i32, i32* %i, align 4
  %Add40 = add i32 %AccessLoad39, 1
  store i32 %Add40, i32* %i, align 4
  br label %WhileCond25

WhileMerge41:                                     ; preds = %WhileCond25
  %AccessLoad42 = load i32, i32* %gcd, align 4
  %Mul43 = mul i32 %AccessLoad42, 100
  %AccessLoad44 = load i32, i32* %sum, align 4
  %AccessLoad45 = load i32, i32* %gcd, align 4
  %Mod46 = srem i32 %AccessLoad44, %AccessLoad45
  %Add47 = add i32 %Mul43, %Mod46
  ret i32 %Add47
}
