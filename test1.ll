; ModuleID = 'module'
source_filename = "module"

@counter = global i32 0

define i32 @increment() {
incrementEntry:
  %tmp_ = load i32, i32* @counter, align 4
  %add = add i32 %tmp_, 1
  store i32 %add, i32* @counter, align 4
  %tmp_1 = load i32, i32* @counter, align 4
  ret i32 %tmp_1
  ret i32 0
}

define i32 @main() {
mainEntry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 3, i32* %b, align 4
  %tmp_ = load i32, i32* %a, align 4
  %tmp_1 = load i32, i32* %b, align 4
  %cmp = icmp sgt i32 %tmp_, %tmp_1
  br i1 %cmp, label %if.then, label %lor.lhs.false

if.then:                                          ; preds = %lor.lhs.false, %mainEntry
  %call_increment2 = call i32 @increment()
  ret i32 %call_increment2
  br label %if.end

if.else:                                          ; preds = %lor.lhs.false
  br label %if.end

if.end:                                           ; preds = %if.else, %if.then
  store i32 3, i32* @counter, align 4
  %tmp_6 = load i32, i32* %a, align 4
  %tmp_7 = load i32, i32* %b, align 4
  %cmp8 = icmp sgt i32 %tmp_6, %tmp_7
  br i1 %cmp8, label %land.lhs.true, label %if.else4

lor.lhs.false:                                    ; preds = %mainEntry
  %call_increment = call i32 @increment()
  %tobool = icmp ne i32 %call_increment, 0
  %lnot = xor i1 %tobool, true
  br i1 %lnot, label %if.then, label %if.else

if.then3:                                         ; preds = %land.lhs.true
  %call_increment11 = call i32 @increment()
  ret i32 %call_increment11
  br label %if.end5

if.else4:                                         ; preds = %land.lhs.true, %if.end
  br label %if.end5

if.end5:                                          ; preds = %if.else4, %if.then3
  store i32 6, i32* @counter, align 4
  %tmp_15 = load i32, i32* %a, align 4
  %tmp_16 = load i32, i32* %b, align 4
  %cmp17 = icmp slt i32 %tmp_15, %tmp_16
  br i1 %cmp17, label %land.lhs.true18, label %if.else13

land.lhs.true:                                    ; preds = %if.end
  %call_increment9 = call i32 @increment()
  %tobool10 = icmp ne i32 %call_increment9, 0
  br i1 %tobool10, label %if.then3, label %if.else4

if.then12:                                        ; preds = %land.lhs.true18
  %call_increment22 = call i32 @increment()
  ret i32 %call_increment22
  br label %if.end14

if.else13:                                        ; preds = %land.lhs.true18, %if.end5
  br label %if.end14

if.end14:                                         ; preds = %if.else13, %if.then12
  store i32 9, i32* @counter, align 4
  %tmp_26 = load i32, i32* %a, align 4
  %tmp_27 = load i32, i32* %b, align 4
  %cmp28 = icmp sgt i32 %tmp_26, %tmp_27
  br i1 %cmp28, label %if.then23, label %lor.lhs.false29

land.lhs.true18:                                  ; preds = %if.end5
  %call_increment19 = call i32 @increment()
  %tobool20 = icmp ne i32 %call_increment19, 0
  %lnot21 = xor i1 %tobool20, true
  br i1 %lnot21, label %if.then12, label %if.else13

if.then23:                                        ; preds = %lor.lhs.false29, %if.end14
  %call_increment32 = call i32 @increment()
  ret i32 %call_increment32
  br label %if.end25

if.else24:                                        ; preds = %lor.lhs.false29
  br label %if.end25

if.end25:                                         ; preds = %if.else24, %if.then23
  ret i32 0

lor.lhs.false29:                                  ; preds = %if.end14
  %call_increment30 = call i32 @increment()
  %tobool31 = icmp ne i32 %call_increment30, 0
  br i1 %tobool31, label %if.then23, label %if.else24
}
