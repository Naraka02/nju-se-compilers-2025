  .text
  .globl main
main:
  addi sp, sp, -96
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
  sw t0, 84(sp)
  li t0, 8
  sw t0, 80(sp)
  li t0, 9
  sw t0, 76(sp)
  li t0, 10
  sw t0, 60(sp)
  li t0, 11
  sw t0, 72(sp)
  li t0, 12
  sw t0, 68(sp)
  li t0, 13
  sw t0, 64(sp)
  li t0, 14
  sw t0, 44(sp)
  li t0, 15
  sw t0, 56(sp)
  li t0, 16
  sw t0, 52(sp)
  li t0, 17
  sw t0, 48(sp)
  li t0, 18
  sw t0, 0(sp)
  li t0, 19
  sw t0, 40(sp)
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
  mv a1, t3
  mv a4, s0
  mul a3, a1, a4
  mv a2, s1
  mv s8, s2
  rem s11, a2, s8
  add s10, a3, s11
  mv s9, s3
  mv s7, s4
  div s6, s9, s7
  sub s5, s10, s6
  sw s5, 28(sp)
  lw t0, 28(sp)
  mv s5, t0
  li t1, 50
  bgt s5, t1, if.then
  j if.else38

if.then:
  lw t0, 28(sp)
  mv s6, t0
  lw t0, 84(sp)
  mv s5, t0
  lw t0, 80(sp)
  mv s10, t0
  add s7, s5, s10
  mul s10, s6, s7
  lw t0, 76(sp)
  mv s7, t0
  div s7, s10, s7
  sw s7, 28(sp)
  lw t0, 28(sp)
  mv s7, t0
  li t1, 100
  blt s7, t1, if.then18
  j if.else

if.then18:
  lw t0, 60(sp)
  mv s7, t0
  lw t0, 72(sp)
  mv s7, t0
  lw t0, 68(sp)
  mv s10, t0
  mul s7, s7, s10
  lw t0, 64(sp)
  mv s10, t0
  rem s10, s7, s10
  add s10, s7, s10
  sw s10, 60(sp)
  j if.end37

if.else:
  lw t0, 44(sp)
  mv s10, t0
  lw t0, 56(sp)
  mv s10, t0
  lw t0, 52(sp)
  mv s7, t0
  mul s10, s10, s7
  lw t0, 48(sp)
  mv s7, t0
  div s7, s10, s7
  sub s7, s10, s7
  sw s7, 44(sp)
  lw t0, 44(sp)
  mv s7, t0
  li t1, 0
  blt s7, t1, if.then35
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
  mv s7, t0
  lw t0, 40(sp)
  mv s7, t0
  lw t0, 36(sp)
  mv s10, t0
  sub s7, s7, s10
  lw t0, 4(sp)
  mv s10, t0
  mul s10, s7, s10
  add s10, s7, s10
  sw s10, 0(sp)
  lw t0, 0(sp)
  mv s10, t0
  li t1, 200
  bgt s10, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 12(sp)
  mv s10, t0
  lw t0, 16(sp)
  mv s10, t0
  mul s7, s10, s10
  lw t0, 20(sp)
  mv s10, t0
  rem s10, s7, s10
  lw t0, 24(sp)
  mv s10, t0
  add s10, s10, s10
  sw s10, 8(sp)
  lw t0, 8(sp)
  mv s10, t0
  li t1, 2
  div s10, s10, t1
  lw t0, 32(sp)
  mv s10, t0
  li t1, 3
  rem s10, s10, t1
  mul s10, s10, s10
  sw s10, 24(sp)
  lw t0, 32(sp)
  mv s10, t0
  li t1, 1
  add s10, s10, t1
  sw s10, 32(sp)
  j while.cond

while.end:
  lw t0, 28(sp)
  mv s10, t0
  lw t0, 24(sp)
  mv s10, t0
  add s10, s10, s10
  mv a0, s10

  addi sp, sp, 0
  li a7, 93
  ecall
