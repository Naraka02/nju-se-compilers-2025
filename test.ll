; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
mainEntry:
  %kMax = alloca i32, align 4
  store i32 6, i32* %kMax, align 4
  %result = alloca i32, align 4
  store i32 0, i32* %result, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %whileCond

whileCond:                                        ; preds = %whileNext, %mainEntry
  %load = load i32, i32* %i, align 4
  %load1 = load i32, i32* %kMax, align 4
  br i32 %load1, label %whileBody, label %whileNext19

whileBody:                                        ; preds = %whileCond
  %j = alloca i32, align 4
  %load2 = load i32, i32* %i, align 4
  store i32 %load2, i32* %j, align 4
  br label %whileCond3

whileCond3:                                       ; preds = %if.merge12, %if.then10, %whileBody
  %load4 = load i32, i32* %j, align 4
  %load5 = load i32, i32* %kMax, align 4
  br i32 %load5, label %whileBody6, label %whileNext

whileBody6:                                       ; preds = %whileCond3
  %load7 = load i32, i32* %j, align 4
  %load8 = load i32, i32* %kMax, align 4
  %sub = sub nuw i32 %load8, 1
  br i32 %sub, label %if.then, label %if.merge

if.then:                                          ; preds = %whileBody6
  br label %whileNext

if.merge:                                         ; preds = %unreachable, %whileBody6
  %load9 = load i32, i32* %j, align 4
  %rem = srem i32 %load9, 2
  br i32 0, label %if.then10, label %if.merge12

if.then10:                                        ; preds = %if.merge
  %load11 = load i32, i32* %j, align 4
  %add = add nuw i32 %load11, 1
  store i32 %add, i32* %j, align 4
  br label %whileCond3

if.merge12:                                       ; preds = %unreachable, %if.merge
  %load13 = load i32, i32* %result, align 4
  %add14 = add nuw i32 %load13, 1
  store i32 %add14, i32* %result, align 4
  %load15 = load i32, i32* %j, align 4
  %add16 = add nuw i32 %load15, 1
  store i32 %add16, i32* %j, align 4
  br label %whileCond3

whileNext:                                        ; preds = %if.then, %whileCond3
  %load17 = load i32, i32* %i, align 4
  %add18 = add nuw i32 %load17, 1
  store i32 %add18, i32* %i, align 4
  br label %whileCond

whileNext19:                                      ; preds = %whileCond
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %b, align 4
  %load20 = load i32, i32* %a, align 4
  %load21 = load i32, i32* %b, align 4
  br i32 0, label %if.then22, label %if.merge23

if.then22:                                        ; preds = %whileNext19
  ret i32 -65535
  br label %if.merge23

if.merge23:                                       ; preds = %if.then22, %whileNext19
  %load24 = load i32, i32* %result, align 4
  ret i32 %load24
}
