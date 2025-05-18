  .text
  .globl main
main:
  addi sp, sp, -112
mainEntry:
  li t0, 6
  sw t0, 0(sp)
  li t0, 0
  sw t0, 4(sp)
  li t0, 0
  sw t0, 8(sp)
  j while.cond

while.cond:
  lw t0, 8(sp)
  sw t0, 12(sp)
  lw t0, 0(sp)
  sw t0, 16(sp)
  lw t0, 12(sp)
  lw t1, 16(sp)
  slt t0, t0, t1
  sw t0, 20(sp)
  lw t0, 20(sp)
  bnez t0, while.body
  j while.end23

while.body:
  lw t0, 8(sp)
  sw t0, 28(sp)
  lw t0, 28(sp)
  sw t0, 24(sp)
  j while.cond3

while.cond3:
  lw t0, 24(sp)
  sw t0, 32(sp)
  lw t0, 0(sp)
  sw t0, 36(sp)
  lw t0, 32(sp)
  lw t1, 36(sp)
  slt t0, t0, t1
  sw t0, 40(sp)
  lw t0, 40(sp)
  bnez t0, while.body7
  j while.end

while.body7:
  lw t0, 24(sp)
  sw t0, 44(sp)
  lw t0, 0(sp)
  sw t0, 48(sp)
  lw t0, 48(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 52(sp)
  lw t0, 44(sp)
  lw t1, 52(sp)
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 56(sp)
  lw t0, 56(sp)
  bnez t0, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  lw t0, 24(sp)
  sw t0, 60(sp)
  lw t0, 60(sp)
  li t1, 2
  rem t0, t0, t1
  sw t0, 64(sp)
  lw t0, 64(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 68(sp)
  lw t0, 68(sp)
  bnez t0, if.then13
  j if.else15

if.then13:
  lw t0, 24(sp)
  sw t0, 72(sp)
  lw t0, 72(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 76(sp)
  lw t0, 76(sp)
  sw t0, 24(sp)
  j while.cond3

if.else15:
  j if.end16

if.end16:
  lw t0, 4(sp)
  sw t0, 80(sp)
  lw t0, 80(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 4(sp)
  lw t0, 24(sp)
  sw t0, 88(sp)
  lw t0, 88(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 92(sp)
  lw t0, 92(sp)
  sw t0, 24(sp)
  j while.cond3

while.end:
  lw t0, 8(sp)
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 100(sp)
  lw t0, 100(sp)
  sw t0, 8(sp)
  j while.cond

while.end23:
  lw t0, 4(sp)
  sw t0, 104(sp)
  lw a0, 104(sp)

done:
  addi sp, sp, 112
  li a7, 93
  ecall
