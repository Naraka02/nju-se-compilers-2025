; ModuleID = 'module'
source_filename = "module"

@gc1 = global i32 2
@gc2 = global i32 5
@gc3 = global i32 7
@g1 = global i32 3
@g2 = global i32 11
@g3 = global i32 13
@g4 = global i32 17

define i32 @main() {
mainEntry:
  %d4 = alloca i32, align 4
  store i32 332, i32* %d4, align 4
  store i32 588, i32* %d4, align 4
  %d5 = alloca i32, align 4
  %AccessLoad128 = load i32, i32* %d4, align 4
  %Mul129 = mul i32 %AccessLoad128, 2
  %Add130 = add i32 %Mul129, 3
  store i32 %Add130, i32* %d5, align 4
  %AccessLoad131 = load i32, i32* %d5, align 4
  %Mod132 = srem i32 %AccessLoad131, 1000
  %Mul133 = mul i32 %Mod132, 2
  %d6 = alloca i32, align 4
  store i32 %Mul133, i32* %d6, align 4
  %AccessLoad209 = load i32, i32* %d4, align 4
  %Add210 = add i32 8628, %AccessLoad209
  %AccessLoad211 = load i32, i32* %d5, align 4
  %Add212 = add i32 %Add210, %AccessLoad211
  %AccessLoad213 = load i32, i32* %d6, align 4
  %Add214 = add i32 %Add212, %AccessLoad213
  ret i32 %Add214
}
