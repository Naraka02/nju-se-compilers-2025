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
  la t2, a0
  sw t0, 0(t2)
  li t0, 15
  mv a1, t0
  li t0, 16
  mv a2, t0
  li t0, 17
  mv a3, t0
  li t0, 18
  sw t0, 0(sp)
  li t0, 19
  mv a5, t0
  li t0, 20
  mv a6, t0
  li t0, 21
  sw t0, 32(sp)
  li t0, 22
  sw t0, 4(sp)
  li t0, 23
  sw t0, 8(sp)
  li t0, 24
  sw t0, 12(sp)
  li t0, 25
  sw t0, 16(sp)
  li t0, 26
  sw t0, 20(sp)
  li t0, 0
  sw t0, 28(sp)
  j while.cond

while.cond:
  lw t0, 28(sp)
  mv a4, t0
  li t1, 8
  blt a4, t1, while.body
  j while.end

while.body:
  sw t3, 40(sp)
  mv t3, s0
  lw t0, 40(sp)
  mul a4, t0, t3
  mv s0, s1
  mv t3, s2
  rem s1, s0, t3
  add t3, a4, s1
  mv s1, s3
  mv a4, s4
  div s3, s1, a4
  sub a4, t3, s3
  sw a4, 24(sp)
  lw t0, 24(sp)
  mv s3, t0
  li t1, 50
  bgt s3, t1, if.then
  j if.else38

if.then:
  lw t0, 24(sp)
  mv t3, t0
  mv s3, s5
  mv s5, s6
  add s6, s3, s5
  mul s3, t3, s6
  mv s6, s7
  div t3, s3, s6
  sw t3, 24(sp)
  lw t0, 24(sp)
  mv s6, t0
  li t1, 100
  blt s6, t1, if.then18
  j if.else

if.then18:
  mv s3, s8
  mv s6, s9
  mv s9, s10
  mul s10, s6, s9
  mv s6, s11
  rem s9, s10, s6
  add s6, s3, s9
  mv s8, s6
  j if.end37

if.else:
  la t2, a0
  lw t0, 0(t2)
  mv s6, t0
  mv s3, a1
  mv s8, a2
  mul a1, s3, s8
  mv s8, a3
  div s3, a1, s8
  sub s8, s6, s3
  la t2, a0
  sw s8, 0(t2)
  la t2, a0
  lw t0, 0(t2)
  mv s3, t0
  li t1, 0
  blt s3, t1, if.then35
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
  la t2, a0
  sw t0, 0(t2)
  mv s3, a5
  mv a5, a6
  sub a6, s3, a5
  lw t0, 32(sp)
  mv s3, t0
  mul a5, a6, s3
  la t2, a0
  lw t0, 0(t2)
  add a6, t0, a5
  sw a6, 0(sp)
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
  lw t0, 8(sp)
  la t2, a0
  sw t0, 0(t2)
  lw t0, 12(sp)
  mv a5, t0
  la t2, a0
  lw t0, 0(t2)
  mul a6, t0, a5
  lw t0, 16(sp)
  la t2, a0
  sw t0, 0(t2)
  la t2, a0
  lw t1, 0(t2)
  rem a5, a6, t1
  lw t0, 20(sp)
  mv a6, t0
  add a0, a5, a6
  la t2, a0
  lw t0, 0(t2)
  sw t0, 4(sp)
  lw t0, 4(sp)
  la t2, a0
  sw t0, 0(t2)
  la t2, a0
  lw t0, 0(t2)
  li t1, 2
  div a6, t0, t1
  lw t0, 28(sp)
  la t2, a0
  sw t0, 0(t2)
  la t2, a0
  lw t0, 0(t2)
  li t1, 3
  rem a5, t0, t1
  mul a0, a6, a5
  la t2, a0
  lw t0, 0(t2)
  sw t0, 20(sp)
  lw t0, 28(sp)
  la t2, a0
  sw t0, 0(t2)
  la t2, a0
  lw t0, 0(t2)
  li t1, 1
  add a5, t0, t1
  sw a5, 28(sp)
  j while.cond

while.end:
  lw t0, 24(sp)
  la t2, a0
  sw t0, 0(t2)
  lw t0, 20(sp)
  mv a5, t0
  la t2, a0
  lw t0, 0(t2)
  add a6, t0, a5
  mv a0, a6

  addi sp, sp, 0
  li a7, 93
  ecall
