  .text
  .globl main
main:
  addi sp, sp, -32
mainEntry:
  li t0, 6
  mv s6, t0
  li t0, 0
  sw t0, 0(sp)
  li t0, 0
  sw t0, 12(sp)
  j while.cond

while.cond:
  lw t0, 12(sp)
  mv a4, t0
  mv a3, s6
  blt a4, a3, while.body
  j while.end23

while.body:
  lw t0, 12(sp)
  mv a6, t0
  sw a6, 16(sp)
  j while.cond3

while.cond3:
  lw t0, 16(sp)
  mv s11, t0
  mv s10, s6
  blt s11, s10, while.body7
  j while.end

while.body7:
  lw t0, 16(sp)
  mv s4, t0
  mv s3, s6
  li t1, 1
  sub s0, s3, t1
  beq s4, s0, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  lw t0, 16(sp)
  sw t0, 24(sp)
  lw t0, 24(sp)
  li t1, 2
  rem a2, t0, t1
  li t1, 0
  beq a2, t1, if.then13
  j if.else15

if.then13:
  lw t0, 16(sp)
  sw t0, 20(sp)
  lw t0, 20(sp)
  li t1, 1
  add s9, t0, t1
  sw s9, 16(sp)
  j while.cond3

if.else15:
  j if.end16

if.end16:
  lw t0, 0(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  li t1, 1
  add s8, t0, t1
  sw s8, 0(sp)
  lw t0, 16(sp)
  sw t0, 28(sp)
  lw t0, 28(sp)
  li t1, 1
  add a1, t0, t1
  sw a1, 16(sp)
  j while.cond3

while.end:
  lw t0, 12(sp)
  mv t3, t0
  li t1, 1
  add t0, t3, t1
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 12(sp)
  j while.cond

while.end23:
  lw t0, 0(sp)
  mv s7, t0
  mv a0, s7

  addi sp, sp, 32
  li a7, 93
  ecall
