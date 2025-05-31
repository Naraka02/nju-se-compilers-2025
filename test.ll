; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  br label %while.cond

while.cond:                                       ; preds = %if.end27, %mainEntry
  br i1 true, label %while.body, label %while.end30

while.body:                                       ; preds = %while.cond
  %is_prime = alloca i32, align 4
  store i32 1, i32* %is_prime, align 4
  br label %while.cond2

while.cond2:                                      ; preds = %if.end, %while.body
  br i1 false, label %while.body7, label %while.end

while.body7:                                      ; preds = %while.cond2
  br i1 true, label %if.then, label %if.else

if.then:                                          ; preds = %while.body7
  store i32 0, i32* %is_prime, align 4
  br label %while.end

if.else:                                          ; preds = %while.body7
  br label %if.end

if.end:                                           ; preds = %if.else
  br label %while.cond2

while.end:                                        ; preds = %if.then, %while.cond2
  %tmp_12 = load i32, i32* %is_prime, align 4
  %cmp13 = icmp eq i32 %tmp_12, 1
  br i1 %cmp13, label %if.then14, label %if.else25

if.then14:                                        ; preds = %while.end
  br i1 false, label %if.then20, label %if.else23

if.then20:                                        ; preds = %if.then14
  br label %if.end24

if.else23:                                        ; preds = %if.then14
  br label %if.end24

if.end24:                                         ; preds = %if.else23, %if.then20
  br label %if.end27

if.else25:                                        ; preds = %while.end
  br label %if.end27

if.end27:                                         ; preds = %if.else25, %if.end24
  br label %while.cond

while.end30:                                      ; preds = %while.cond
  br label %while.cond31

while.cond31:                                     ; preds = %if.end46, %while.end30
  br i1 true, label %while.body34, label %while.end54

while.body34:                                     ; preds = %while.cond31
  br i1 true, label %if.then38, label %if.else42

if.then38:                                        ; preds = %while.body34
  br label %if.end46

if.else42:                                        ; preds = %while.body34
  br label %if.end46

if.end46:                                         ; preds = %if.else42, %if.then38
  br label %while.cond31

while.end54:                                      ; preds = %while.cond31
  br label %while.cond55

while.cond55:                                     ; preds = %if.end72, %while.end54
  br i1 true, label %while.body59, label %while.end73

while.body59:                                     ; preds = %while.cond55
  br i1 false, label %if.then66, label %if.else69

if.then66:                                        ; preds = %while.body59
  br label %if.end72

if.else69:                                        ; preds = %while.body59
  br label %if.end72

if.end72:                                         ; preds = %if.else69, %if.then66
  br label %while.cond55

while.end73:                                      ; preds = %while.cond55
  %final_result = alloca i32, align 4
  store i32 0, i32* %final_result, align 4
  br i1 false, label %if.then77, label %if.else81

if.then77:                                        ; preds = %while.end73
  store i32 1, i32* %final_result, align 4
  br label %if.end93

if.else81:                                        ; preds = %while.end73
  br i1 false, label %if.then85, label %if.else89

if.then85:                                        ; preds = %if.else81
  store i32 1, i32* %final_result, align 4
  br label %if.end92

if.else89:                                        ; preds = %if.else81
  store i32 0, i32* %final_result, align 4
  br label %if.end92

if.end92:                                         ; preds = %if.else89, %if.then85
  br label %if.end93

if.end93:                                         ; preds = %if.end92, %if.then77
  br label %while.cond94

while.cond94:                                     ; preds = %if.end115, %if.end93
  %tmp_95 = load i32, i32* %final_result, align 4
  %cmp96 = icmp sgt i32 %tmp_95, 0
  br i1 %cmp96, label %while.body97, label %while.end116

while.body97:                                     ; preds = %while.cond94
  %tmp_98 = load i32, i32* %final_result, align 4
  %rem99 = srem i32 %tmp_98, 3
  %cmp100 = icmp eq i32 %rem99, 0
  br i1 %cmp100, label %if.then101, label %if.else104

if.then101:                                       ; preds = %while.body97
  %tmp_102 = load i32, i32* %final_result, align 4
  %div103 = sdiv i32 %tmp_102, 2
  store i32 %div103, i32* %final_result, align 4
  br label %if.end115

if.else104:                                       ; preds = %while.body97
  %tmp_105 = load i32, i32* %final_result, align 4
  %rem106 = srem i32 %tmp_105, 4
  %cmp107 = icmp eq i32 %rem106, 1
  br i1 %cmp107, label %if.then108, label %if.else111

if.then108:                                       ; preds = %if.else104
  %tmp_109 = load i32, i32* %final_result, align 4
  %sub110 = sub nsw i32 %tmp_109, 5
  store i32 %sub110, i32* %final_result, align 4
  br label %if.end114

if.else111:                                       ; preds = %if.else104
  %tmp_112 = load i32, i32* %final_result, align 4
  %sub113 = sub nsw i32 %tmp_112, 1
  store i32 %sub113, i32* %final_result, align 4
  br label %if.end114

if.end114:                                        ; preds = %if.else111, %if.then108
  br label %if.end115

if.end115:                                        ; preds = %if.end114, %if.then101
  br label %while.cond94

while.end116:                                     ; preds = %while.cond94
  %tmp_117 = load i32, i32* %final_result, align 4
  ret i32 %tmp_117
}
