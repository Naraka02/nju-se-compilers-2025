  .text
  .globl main
main:
  addi sp, sp, -32
mainEntry:
  li t0, 6
  mv t3, t0
  li t0, 0
  sw t0, 0(sp)
  li t0, 0
  mv s1, t0
  j while.cond

while.cond:
  mv s2, s1
  mv s3, t3
  blt s2, s3, while.body
  j while.end23

while.body:
  mv s6, s1
  mv s5, s6
  j while.cond3

while.cond3:
  mv s7, s5
  mv s8, t3
  blt s7, s8, while.body7
  j while.end

while.body7:
  mv s10, s5
  mv s11, t3
  li t1, 1
  sub a1, s11, t1
  beq s10, a1, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  mv a3, s5
  li t1, 2
  rem a4, a3, t1
  li t1, 0
  beq a4, t1, if.then13
  j if.else15

if.then13:
  mv a6, s5
  li t1, 1
  add s0, a6, t1
  mv s5, s0
  j while.cond3

if.else15:
  j if.end16

if.end16:
  lw t0, 0(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 0(sp)
  sw s5, 12(sp)
  lw t0, 12(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 16(sp)
  lw t0, 16(sp)
  mv s5, t0
  j while.cond3

while.end:
  sw s1, 20(sp)
  lw t0, 20(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 24(sp)
  lw t0, 24(sp)
  mv s1, t0
  j while.cond

while.end23:
  lw t0, 0(sp)
  mv s0, t0
  mv a0, s0

  addi sp, sp, 32
  li a7, 93
  ecall
