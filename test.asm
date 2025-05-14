  .text
  .globl main
main:
  addi sp, sp, -48
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv s0, t0
  li t0, 3
  mv s1, t0
  li t0, 4
  mv s2, t0
  li t0, 5
  mv s3, t0
  li t0, 6
  mv s4, t0
  li t0, 7
  mv s5, t0
  li t0, 8
  mv s6, t0
  li t0, 9
  mv s7, t0
  li t0, 10
  mv s8, t0
  li t0, 11
  mv s9, t0
  li t0, 12
  mv s10, t0
  li t0, 13
  mv s11, t0
  li t0, 14
  mv a1, t0
  li t0, 15
  mv a2, t0
  li t0, 16
  mv a3, t0
  li t0, 17
  mv a4, t0
  li t0, 18
  sw t0, 0(sp)
  li t0, 19
  mv a6, t0
  li t0, 20
  sw t0, 36(sp)
  li t0, 21
  sw t0, 4(sp)
  li t0, 22
  sw t0, 8(sp)
  li t0, 23
  sw t0, 12(sp)
  li t0, 24
  sw t0, 16(sp)
  li t0, 25
  sw t0, 20(sp)
  li t0, 26
  sw t0, 24(sp)
  li t0, 0
  sw t0, 32(sp)
  j while.cond

while.cond:
  lw t0, 32(sp)
  mv a5, t0
  li t1, 8
  blt a5, t1, while.body
  j while.end

while.body:
  sw t3, 40(sp)
  mv t3, s0
  lw t0, 40(sp)
  mul s0, t0, t3
  mv t3, s1
  mv s1, s2
  rem s2, t3, s1
  add s1, s0, s2
  mv s2, s3
  mv s3, s4
  div s4, s2, s3
  sub s3, s1, s4
  sw s3, 28(sp)
  lw t0, 28(sp)
  mv s3, t0
  li t1, 50
  bgt s3, t1, if.then
  j if.else38

if.then:
  lw t0, 28(sp)
  mv s3, t0
  mv s4, s5
  mv s5, s6
  add s6, s4, s5
  mul s5, s3, s6
  mv s6, s7
  div s7, s5, s6
  sw s7, 28(sp)
  lw t0, 28(sp)
  mv s7, t0
  li t1, 100
  blt s7, t1, if.then18
  j if.else

if.then18:
  mv s7, s8
  mv s6, s9
  mv s9, s10
  mul s10, s6, s9
  mv s9, s11
  rem s11, s10, s9
  add s9, s7, s11
  mv s8, s9
  j if.end37

if.else:
  mv s9, a1
  mv s8, a2
  mv a2, a3
  mul a3, s8, a2
  mv a2, a4
  div a4, a3, a2
  sub a2, s9, a4
  mv a1, a2
  mv a2, a1
  li t1, 0
  blt a2, t1, if.then35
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
  lw t0, 0(sp)
  mv a2, t0
  mv a1, a6
  lw t0, 36(sp)
  mv a6, t0
  sub a4, a1, a6
  lw t0, 4(sp)
  mv a6, t0
  mul a1, a4, a6
  add a6, a2, a1
  sw a6, 0(sp)
  lw t0, 0(sp)
  mv a6, t0
  li t1, 200
  bgt a6, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 12(sp)
  mv a6, t0
  lw t0, 16(sp)
  mv a1, t0
  mul a2, a6, a1
  lw t0, 20(sp)
  mv a1, t0
  rem a6, a2, a1
  lw t0, 24(sp)
  mv a1, t0
  add a2, a6, a1
  sw a2, 8(sp)
  lw t0, 8(sp)
  mv a2, t0
  li t1, 2
  div a1, a2, t1
  lw t0, 32(sp)
  mv a2, t0
  li t1, 3
  rem a6, a2, t1
  mul a2, a1, a6
  sw a2, 24(sp)
  lw t0, 32(sp)
  mv a2, t0
  li t1, 1
  add a6, a2, t1
  sw a6, 32(sp)
  j while.cond

while.end:
  lw t0, 28(sp)
  mv a6, t0
  lw t0, 24(sp)
  mv a2, t0
  add a1, a6, a2
  mv a0, a1

  addi sp, sp, 48
  li a7, 93
  ecall
