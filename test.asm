  .text
  .globl main
main:
  addi sp, sp, -48
mainEntry:
  li t0, 1
  mv s0, t0
  li t0, 2
  mv s1, t0
  li t0, 3
  mv a1, t0
  li t0, 4
  mv a2, t0
  li t0, 5
  mv a3, t0
  li t0, 6
  mv a4, t0
  li t0, 7
  mv a5, t0
  li t0, 8
  mv a6, t0
  li t0, 9
  mv a7, t0
  li t0, 10
  mv s2, t0
  li t0, 11
  mv s3, t0
  li t0, 12
  mv s4, t0
  li t0, 13
  mv s5, t0
  li t0, 14
  mv s6, t0
  li t0, 15
  mv s7, t0
  li t0, 16
  mv s8, t0
  li t0, 17
  mv s9, t0
  li t0, 18
  sw t0, 28(sp)
  li t0, 19
  mv s11, t0
  li t0, 20
  mv t3, t0
  li t0, 21
  mv t6, t0
  li t0, 22
  sw t0, 0(sp)
  li t0, 23
  sw t0, 4(sp)
  li t0, 24
  sw t0, 8(sp)
  li t0, 25
  sw t0, 12(sp)
  li t0, 26
  sw t0, 16(sp)
  li t0, 0
  sw t0, 24(sp)
  j while.cond

while.cond:
  lw t0, 24(sp)
  mv s10, t0
  li t1, 8
  blt s10, t1, while.body
  j while.end

while.body:
  sw s0, 36(sp)
  mv s0, s1
  lw t0, 36(sp)
  mul s10, t0, s0
  mv s1, a1
  mv s0, a2
  rem a1, s1, s0
  add s0, s10, a1
  mv a1, a3
  mv s10, a4
  div a3, a1, s10
  sub s10, s0, a3
  sw s10, 20(sp)
  lw t0, 20(sp)
  mv a3, t0
  li t1, 50
  bgt a3, t1, if.then
  j if.else38

if.then:
  lw t0, 20(sp)
  mv s0, t0
  mv a3, a5
  mv a5, a6
  add a6, a3, a5
  mul a3, s0, a6
  mv a6, a7
  div s0, a3, a6
  sw s0, 20(sp)
  lw t0, 20(sp)
  mv a6, t0
  li t1, 100
  blt a6, t1, if.then18
  j if.else

if.then18:
  mv a3, s2
  mv a6, s3
  mv s3, s4
  mul s4, a6, s3
  mv a6, s5
  rem s3, s4, a6
  add a6, a3, s3
  mv s2, a6
  j if.end37

if.else:
  mv a6, s6
  mv a3, s7
  mv s2, s8
  mul s7, a3, s2
  mv s2, s9
  div a3, s7, s2
  sub s2, a6, a3
  mv s6, s2
  mv a3, s6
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
  lw t0, 28(sp)
  mv s6, t0
  mv a3, s11
  mv s11, t3
  sub t3, a3, s11
  mv a3, t6
  mul s11, t3, a3
  add a3, s6, s11
  sw a3, 28(sp)
  lw t0, 28(sp)
  mv s11, t0
  li t1, 200
  bgt s11, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 4(sp)
  mv s6, t0
  lw t0, 8(sp)
  mv s11, t0
  mul a3, s6, s11
  lw t0, 12(sp)
  mv s6, t0
  rem s11, a3, s6
  lw t0, 16(sp)
  mv a3, t0
  add s6, s11, a3
  sw s6, 0(sp)
  lw t0, 0(sp)
  mv s6, t0
  li t1, 2
  div a3, s6, t1
  lw t0, 24(sp)
  mv s6, t0
  li t1, 3
  rem s11, s6, t1
  mul s6, a3, s11
  sw s6, 16(sp)
  lw t0, 24(sp)
  mv s6, t0
  li t1, 1
  add s11, s6, t1
  sw s11, 24(sp)
  j while.cond

while.end:
  lw t0, 20(sp)
  mv s6, t0
  lw t0, 16(sp)
  mv s11, t0
  add a3, s6, s11
  mv a0, a3

  addi sp, sp, 0
  li a7, 93
  ecall
