; ModuleID = 'module'
source_filename = "module"

define i32 @max(i32 %0, i32 %1) {
maxEntry:
  %x = alloca i32, align 4
  store i32 %0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 %1, i32* %y, align 4
  %load = load i32, i32* %x, align 4
  %load1 = load i32, i32* %y, align 4
  br i32 %load1, label %if.then, label %if.else

if.then:                                          ; preds = %maxEntry
  %load2 = load i32, i32* %x, align 4
  ret i32 %load2
  br label %if.merge

if.else:                                          ; preds = %maxEntry
  %load3 = load i32, i32* %y, align 4
  ret i32 %load3
  br label %if.merge

if.merge:                                         ; preds = %if.else, %if.then
}

define i32 @gcd(i32 %0, i32 %1) {
gcdEntry:
  %a = alloca i32, align 4
  store i32 %0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %1, i32* %b, align 4
  br label %whileCond

whileCond:                                        ; preds = %whileBody, %gcdEntry
  %load = load i32, i32* %b, align 4
  br i32 %load, label %whileBody, label %whileNext

whileBody:                                        ; preds = %whileCond
  %r = alloca i32, align 4
  %load1 = load i32, i32* %a, align 4
  %load2 = load i32, i32* %b, align 4
  %rem = srem i32 %load1, %load2
  store i32 %rem, i32* %r, align 4
  %load3 = load i32, i32* %b, align 4
  store i32 %load3, i32* %a, align 4
  %load4 = load i32, i32* %r, align 4
  store i32 %load4, i32* %b, align 4
  br label %whileCond

whileNext:                                        ; preds = %whileCond
  %load5 = load i32, i32* %a, align 4
  ret i32 %load5
}

define i32 @main() {
mainEntry:
  %call_gcd = call i32 @gcd(i32 7, i32 2)
  %call_gcd1 = call i32 @gcd(i32 18, i32 12)
  %call_max = call i32 @max(i32 %call_gcd, i32 %call_gcd1)
  ret i32 %call_max
}
