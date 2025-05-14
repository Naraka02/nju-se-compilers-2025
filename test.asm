  .text
  .globl main
main:
  addi sp, sp, -128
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
  sw t0, 92(sp)
  li t0, 11
  mv s9, t0
  li t0, 12
  mv s10, t0
  li t0, 13
  sw t0, 100(sp)
  li t0, 14
  sw t0, 52(sp)
  li t0, 15
  sw t0, 80(sp)
  li t0, 16
  sw t0, 72(sp)
  li t0, 17
  sw t0, 60(sp)
  li t0, 18
  sw t0, 0(sp)
  li t0, 19
  sw t0, 44(sp)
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
  mv a5, t3
  mv a6, s0
  mul t0, a5, a6
  sw t0, 48(sp)
  mv a6, s1
  mv a1, s2
  rem t0, a6, a1
  sw t0, 56(sp)
  lw t0, 48(sp)
  lw t1, 56(sp)
  add a1, t0, t1
  mv a4, s3
  sw s4, 64(sp)
  lw t1, 64(sp)
  div t0, a4, t1
  sw t0, 68(sp)
  lw t1, 68(sp)
  sub a4, a1, t1
  sw a4, 28(sp)
  lw t0, 28(sp)
  mv a3, t0
  li t1, 50
  bgt a3, t1, if.then
  j if.else38

if.then:
  lw t0, 28(sp)
  mv a3, t0
  mv a2, s5
  sw s6, 84(sp)
  lw t1, 84(sp)
  add t0, a2, t1
  sw t0, 88(sp)
  lw t1, 88(sp)
  mul a2, a3, t1
  mv s8, s7
  div t0, a2, s8
  sw t0, 96(sp)
  lw t0, 96(sp)
  sw t0, 28(sp)
  lw t0, 28(sp)
  mv s8, t0
  li t1, 100
  blt s8, t1, if.then18
  j if.else

if.then18:
  lw t0, 92(sp)
  sw t0, 104(sp)
  mv s11, s9
  sw s10, 108(sp)
  lw t1, 108(sp)
  mul t0, s11, t1
  sw t0, 112(sp)
  lw t0, 100(sp)
  mv t3, t0
  lw t0, 112(sp)
  rem s0, t0, t3
  lw t0, 104(sp)
  add a5, t0, s0
  sw a5, 92(sp)
  j if.end37

if.else:
  lw t0, 52(sp)
  mv t3, t0
  lw t0, 80(sp)
  mv s0, t0
  lw t0, 72(sp)
  mv a5, t0
  mul s1, s0, a5
  lw t0, 60(sp)
  mv s2, t0
  div a6, s1, s2
  sub s3, t3, a6
  sw s3, 52(sp)
  lw t0, 52(sp)
  mv s0, t0
  li t1, 0
  blt s0, t1, if.then35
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
  mv s0, t0
  lw t0, 44(sp)
  mv a5, t0
  lw t0, 36(sp)
  mv s1, t0
  sub s2, a5, s1
  lw t0, 4(sp)
  mv t3, t0
  mul a6, s2, t3
  add s3, s0, a6
  sw s3, 0(sp)
  lw t0, 0(sp)
  mv a5, t0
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
  lw t0, 12(sp)
  mv a5, t0
  lw t0, 16(sp)
  mv s1, t0
  mul s2, a5, s1
  lw t0, 20(sp)
  mv t3, t0
  rem s0, s2, t3
  lw t0, 24(sp)
  mv a6, t0
  add s3, s0, a6
  sw s3, 8(sp)
  lw t0, 8(sp)
  mv a5, t0
  li t1, 2
  div s1, a5, t1
  lw t0, 32(sp)
  mv s2, t0
  li t1, 3
  rem t3, s2, t1
  mul s0, s1, t3
  sw s0, 24(sp)
  lw t0, 32(sp)
  mv a5, t0
  li t1, 1
  add s2, a5, t1
  sw s2, 32(sp)
  j while.cond

while.end:
  lw t0, 28(sp)
  mv a5, t0
  lw t0, 24(sp)
  mv s2, t0
  add s1, a5, s2
  mv a0, s1

  addi sp, sp, 0
  li a7, 93
  ecall
