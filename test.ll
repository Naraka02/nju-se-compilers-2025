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
  %a1 = alloca i32, align 4
  store i32 9, i32* %a1, align 4
  %a2 = alloca i32, align 4
  store i32 25, i32* %a2, align 4
  %a3 = alloca i32, align 4
  store i32 72, i32* %a3, align 4
  %a4 = alloca i32, align 4
  store i32 9, i32* %a4, align 4
  %a5 = alloca i32, align 4
  store i32 55, i32* %a5, align 4
  %a6 = alloca i32, align 4
  store i32 64, i32* %a6, align 4
  %a7 = alloca i32, align 4
  store i32 7, i32* %a7, align 4
  %a8 = alloca i32, align 4
  store i32 -35, i32* %a8, align 4
  %b1 = alloca i32, align 4
  store i32 -13, i32* %b1, align 4
  %b2 = alloca i32, align 4
  store i32 -39, i32* %b2, align 4
  %b3 = alloca i32, align 4
  store i32 -153, i32* %b3, align 4
  %b4 = alloca i32, align 4
  store i32 96, i32* %b4, align 4
  %b5 = alloca i32, align 4
  store i32 192, i32* %b5, align 4
  %b6 = alloca i32, align 4
  store i32 415, i32* %b6, align 4
  %b7 = alloca i32, align 4
  store i32 66, i32* %b7, align 4
  %b8 = alloca i32, align 4
  store i32 511, i32* %b8, align 4
  %b9 = alloca i32, align 4
  store i32 55, i32* %b9, align 4
  %b10 = alloca i32, align 4
  store i32 26, i32* %b10, align 4
  %c1 = alloca i32, align 4
  store i32 207, i32* %c1, align 4
  %c2 = alloca i32, align 4
  store i32 208, i32* %c2, align 4
  %c3 = alloca i32, align 4
  store i32 139, i32* %c3, align 4
  %c4 = alloca i32, align 4
  store i32 165, i32* %c4, align 4
  %c5 = alloca i32, align 4
  store i32 130, i32* %c5, align 4
  %c6 = alloca i32, align 4
  store i32 785, i32* %c6, align 4
  %c7 = alloca i32, align 4
  store i32 451, i32* %c7, align 4
  %c8 = alloca i32, align 4
  store i32 2255, i32* %c8, align 4
  %c9 = alloca i32, align 4
  store i32 2233, i32* %c9, align 4
  %c10 = alloca i32, align 4
  store i32 558, i32* %c10, align 4
  %d1 = alloca i32, align 4
  store i32 9, i32* %d1, align 4
  %d2 = alloca i32, align 4
  store i32 44, i32* %d2, align 4
  %d3 = alloca i32, align 4
  store i32 24, i32* %d3, align 4
  %d4 = alloca i32, align 4
  store i32 332, i32* %d4, align 4
  store i32 588, i32* %d4, align 4
  %d5 = alloca i32, align 4
  store i32 1179, i32* %d5, align 4
  %d6 = alloca i32, align 4
  store i32 358, i32* %d6, align 4
  ret i32 10753
}
