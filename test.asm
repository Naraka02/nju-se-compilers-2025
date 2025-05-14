  .text
  .globl main
main:
  addi sp, sp, -48
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv s1, t0
  li t0, 3
  mv s2, t0
  li t0, 4
  mv s3, t0
  li t0, 5
  mv s4, t0
  li t0, 6
  mv s5, t0
  li t0, 7
  mv s6, t0
  li t0, 8
  mv s7, t0
  li t0, 9
  mv s8, t0
  li t0, 10
  mv s9, t0
  li t0, 11
  mv s10, t0
  li t0, 12
  mv s11, t0
  li t0, 13
  mv a1, t0
  li t0, 14
  mv a2, t0
  li t0, 15
  mv a3, t0
  li t0, 16
  mv a4, t0
  li t0, 17
  mv a5, t0
  li t0, 18
  mv a6, t0
  li t0, 19
  sw t0, 40(sp)
  li t0, 20
  sw t0, 4(sp)
  li t0, 21
  sw t0, 8(sp)
  li t0, 22
  sw t0, 12(sp)
  li t0, 23
  sw t0, 16(sp)
  li t0, 24
  sw t0, 20(sp)
  li t0, 25
  sw t0, 24(sp)
  li t0, 26
  sw t0, 28(sp)
  li t0, 0
  sw t0, 36(sp)
  j while.cond

while.cond:
  lw t0, 36(sp)
  mv s0, t0
  li t1, 8
  blt s0, t1, while.body
  j while.end

while.body:
  sw t3, 44(sp)
  mv t3, s1
  lw t0, 44(sp)
  mul s1, t0, t3
  mv t3, s2
  mv s2, s3
  rem s3, t3, s2
  add s2, s1, s3
  mv s3, s4
  mv s4, s5
  div s5, s3, s4
  sub s4, s2, s5
  sw s4, 32(sp)
  lw t0, 32(sp)
  mv s4, t0
  li t1, 50
  bgt s4, t1, if.then
  j if.else38

if.then:
  lw t0, 32(sp)
  mv s4, t0
  mv s5, s6
  mv s6, s7
  add s7, s5, s6
  mul s6, s4, s7
  mv s7, s8
  div s8, s6, s7
  sw s8, 32(sp)
  lw t0, 32(sp)
  mv s8, t0
  li t1, 100
  blt s8, t1, if.then18
  j if.else

if.then18:
  mv s8, s9
  mv s7, s10
  mv s10, s11
  mul s11, s7, s10
  mv s10, a1
  rem a1, s11, s10
  add s10, s8, a1
  mv s9, s10
  j if.end37

if.else:
  mv s10, a2
  mv s9, a3
  mv a3, a4
  mul a4, s9, a3
  mv a3, a5
  div a5, a4, a3
  sub a3, s10, a5
  mv a2, a3
  mv a3, a2
  li t1, 0
  blt a3, t1, if.then35
  j if.else36

if.then35:
  j while.end

if.else36:
  j if.end

if.end:
  j if.end37

if.end37:
  j if.end51

if.else38:
  mv a3, a6
  lw t0, 40(sp)
  mv a2, t0
  lw t0, 4(sp)
  mv a5, t0
  sub s10, a2, a5
  lw t0, 8(sp)
  mv a5, t0
  mul a2, s10, a5
  add a5, a3, a2
  mv a6, a5
  mv a5, a6
  li t1, 200
  bgt a5, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 16(sp)
  mv a5, t0
  lw t0, 20(sp)
  mv a6, t0
  mul a2, a5, a6
  lw t0, 24(sp)
  mv a6, t0
  rem a5, a2, a6
  lw t0, 28(sp)
  mv a6, t0
  add a2, a5, a6
  sw a2, 12(sp)
  lw t0, 12(sp)
  mv a2, t0
  li t1, 2
  div a6, a2, t1
  lw t0, 36(sp)
  mv a2, t0
  li t1, 3
  rem a5, a2, t1
  mul a2, a6, a5
  sw a2, 28(sp)
  lw t0, 36(sp)
  mv a2, t0
  li t1, 1
  add a5, a2, t1
  sw a5, 36(sp)
  j while.cond

while.end:
  lw t0, 32(sp)
  mv a5, t0
  lw t0, 28(sp)
  mv a2, t0
  add a6, a5, a2
  mv a0, a6

  addi sp, sp, 0
  li a7, 93
  ecall
