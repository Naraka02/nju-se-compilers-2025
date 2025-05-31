; ModuleID = 'module'
source_filename = "module"

@INT_MAX = global i32 2147483647
@INT_MIN = global i32 -2147483648

define i32 @main() {
mainEntry:
  %c = alloca i32, align 4
  store i32 -1, i32* %c, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  br label %while.cond

while.cond:                                       ; preds = %if.end78, %mainEntry
  br i1 true, label %while.body, label %while.end

while.body:                                       ; preds = %while.cond
  br i1 false, label %if.then, label %if.else

if.then:                                          ; preds = %while.body
  store i32 -10, i32* %result, align 4
  store i32 0, i32* %c, align 4
  br label %if.end

if.else:                                          ; preds = %while.body
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  br i1 false, label %if.then12, label %if.else14

if.then12:                                        ; preds = %if.end
  %tmp_13 = load i32, i32* %result, align 4
  %div = sdiv i32 %tmp_13, 2
  store i32 %div, i32* %result, align 4
  br label %if.end15

if.else14:                                        ; preds = %if.end
  br label %if.end15

if.end15:                                         ; preds = %if.else14, %if.then12
  %tmp_16 = load i32, i32* %c, align 4
  %cmp17 = icmp ne i32 %tmp_16, 0
  br i1 %cmp17, label %if.then18, label %if.else36

if.then18:                                        ; preds = %if.end15
  %tmp_19 = load i32, i32* %result, align 4
  %tmp_20 = load i32, i32* %c, align 4
  %rem = srem i32 %tmp_19, %tmp_20
  %cmp21 = icmp eq i32 %rem, 0
  br i1 %cmp21, label %if.then22, label %if.else25

if.then22:                                        ; preds = %if.then18
  %tmp_23 = load i32, i32* %result, align 4
  %add24 = add nsw i32 %tmp_23, 1
  store i32 %add24, i32* %result, align 4
  br label %if.end35

if.else25:                                        ; preds = %if.then18
  %tmp_26 = load i32, i32* %result, align 4
  %tmp_27 = load i32, i32* %c, align 4
  %div28 = sdiv i32 %tmp_26, %tmp_27
  %cmp29 = icmp slt i32 %div28, -5
  br i1 %cmp29, label %if.then30, label %if.else33

if.then30:                                        ; preds = %if.else25
  %tmp_31 = load i32, i32* %result, align 4
  %mul32 = mul nsw i32 %tmp_31, 2
  store i32 %mul32, i32* %result, align 4
  br label %if.end34

if.else33:                                        ; preds = %if.else25
  br label %if.end34

if.end34:                                         ; preds = %if.else33, %if.then30
  br label %if.end35

if.end35:                                         ; preds = %if.end34, %if.then22
  br label %if.end37

if.else36:                                        ; preds = %if.end15
  br label %if.end37

if.end37:                                         ; preds = %if.else36, %if.end35
  %tmp_40 = load i32, i32* %result, align 4
  %cmp41 = icmp eq i32 0, %tmp_40
  br i1 %cmp41, label %if.then42, label %if.else45

if.then42:                                        ; preds = %if.end37
  %tmp_43 = load i32, i32* %result, align 4
  %add44 = add nsw i32 %tmp_43, 1
  store i32 %add44, i32* %result, align 4
  br label %if.end46

if.else45:                                        ; preds = %if.end37
  br label %if.end46

if.end46:                                         ; preds = %if.else45, %if.then42
  br i1 false, label %if.then52, label %if.else57

if.then52:                                        ; preds = %if.end46
  %tmp_53 = load i32, i32* %result, align 4
  %sub54 = sub nsw i32 %tmp_53, 100
  store i32 %sub54, i32* %result, align 4
  br label %if.end68

if.else57:                                        ; preds = %if.end46
  %tmp_58 = load i32, i32* %c, align 4
  %mul59 = mul nsw i32 %tmp_58, 3
  %cmp62 = icmp sle i32 %mul59, -2147483643
  br i1 %cmp62, label %if.then63, label %if.else66

if.then63:                                        ; preds = %if.else57
  %tmp_64 = load i32, i32* %result, align 4
  %add65 = add nsw i32 %tmp_64, 5
  store i32 %add65, i32* %result, align 4
  br label %if.end67

if.else66:                                        ; preds = %if.else57
  br label %if.end67

if.end67:                                         ; preds = %if.else66, %if.then63
  br label %if.end68

if.end68:                                         ; preds = %if.end67, %if.then52
  br i1 false, label %if.then72, label %if.else75

if.then72:                                        ; preds = %if.end68
  br label %if.end78

if.else75:                                        ; preds = %if.end68
  %tmp_76 = load i32, i32* %c, align 4
  %add77 = add nsw i32 %tmp_76, 3
  store i32 %add77, i32* %c, align 4
  br label %if.end78

if.end78:                                         ; preds = %if.else75, %if.then72
  br label %while.cond

while.end:                                        ; preds = %while.cond
  br i1 false, label %if.then85, label %if.else89

if.then85:                                        ; preds = %while.end
  ret i32 1

if.else89:                                        ; preds = %while.end
  br i1 true, label %if.then93, label %if.else98

if.then93:                                        ; preds = %if.else89
  ret i32 0

if.else98:                                        ; preds = %if.else89
  ret i32 1073741823

if.end103:                                        ; No predecessors!
  br label %if.end104

if.end104:                                        ; preds = %if.end103
  ret i32 0
}
