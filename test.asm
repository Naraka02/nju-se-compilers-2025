  .text
  .globl main
main:
  addi sp, sp, -80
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
  sw t0, 0(sp)
  li t0, 11
  mv s9, t0
  li t0, 12
  mv s10, t0
  li t0, 13
  sw t0, 64(sp)
  li t0, 14
  sw t0, 4(sp)
  li t0, 15
  sw t0, 8(sp)
  li t0, 16
  sw t0, 12(sp)
  li t0, 17
  sw t0, 16(sp)
  li t0, 18
  sw t0, 20(sp)
  li t0, 19
  sw t0, 24(sp)
  li t0, 20
  sw t0, 28(sp)
  li t0, 21
  sw t0, 32(sp)
  li t0, 22
  sw t0, 36(sp)
  li t0, 23
  sw t0, 40(sp)
  li t0, 24
  sw t0, 44(sp)
  li t0, 25
  sw t0, 48(sp)
  li t0, 26
  sw t0, 52(sp)
  li t0, 0
  sw t0, 60(sp)
  j while.cond

while.cond:
  lw t0, 60(sp)
  mv s8, t0
  li t1, 8
  blt s8, t1, while.body
  j while.end

while.body:
  sw t3, 72(sp)
  mv t3, s0
  lw t0, 72(sp)
  mul s8, t0, t3
  mv s0, s1
  mv t3, s2
  rem s1, s0, t3
  add t3, s8, s1
  mv s1, s3
  mv s8, s4
  div s3, s1, s8
  sub s8, t3, s3
  sw s8, 56(sp)
  lw t0, 56(sp)
  mv s3, t0
  li t1, 50
  bgt s3, t1, if.then
  j if.else38

if.then:
  lw t0, 56(sp)
  mv t3, t0
  mv s3, s5
  mv s5, s6
  add s6, s3, s5
  mul s3, t3, s6
  mv s6, s7
  div t3, s3, s6
  sw t3, 56(sp)
  lw t0, 56(sp)
  mv s6, t0
  li t1, 100
  blt s6, t1, if.then18
  j if.else

if.then18:
  lw t0, 0(sp)
  mv s3, t0
  mv s6, s9
  mv s9, s10
  mul s10, s6, s9
  lw t0, 64(sp)
  mv s6, t0
  rem s9, s10, s6
  add s10, s3, s9
  sw s10, 0(sp)
  j if.end37

if.else:
  lw t0, 4(sp)
  mv s9, t0
  lw t0, 8(sp)
  mv s3, t0
  lw t0, 12(sp)
  mv s10, t0
  mul s6, s3, s10
  lw t0, 16(sp)
  mv s3, t0
  div s10, s6, s3
  sub s6, s9, s10
  sw s6, 4(sp)
  lw t0, 4(sp)
  mv s10, t0
  li t1, 0
  blt s10, t1, if.then35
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
  lw t0, 20(sp)
  mv s9, t0
  lw t0, 24(sp)
  mv s10, t0
  lw t0, 28(sp)
  mv s6, t0
  sub s3, s10, s6
  lw t0, 32(sp)
  mv s10, t0
  mul s6, s3, s10
  add s3, s9, s6
  sw s3, 20(sp)
  lw t0, 20(sp)
  mv s6, t0
  li t1, 200
  bgt s6, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 40(sp)
  mv s9, t0
  lw t0, 44(sp)
  mv s6, t0
  mul s3, s9, s6
  lw t0, 48(sp)
  mv s9, t0
  rem s6, s3, s9
  lw t0, 52(sp)
  mv s3, t0
  add s9, s6, s3
  sw s9, 36(sp)
  lw t0, 36(sp)
  mv s9, t0
  li t1, 2
  div s3, s9, t1
  lw t0, 60(sp)
  mv s9, t0
  li t1, 3
  rem s6, s9, t1
  mul s9, s3, s6
  sw s9, 52(sp)
  lw t0, 60(sp)
  mv s9, t0
  li t1, 1
  add s6, s9, t1
  sw s6, 60(sp)
  j while.cond

while.end:
  lw t0, 56(sp)
  mv s9, t0
  lw t0, 52(sp)
  mv s6, t0
  add s3, s9, s6
  mv a0, s3

  addi sp, sp, 0
  li a7, 93
  ecall
