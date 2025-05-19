  .text
  .globl main
main:
  addi sp, sp, -80
mainEntry:
  li t0, 4
  sw t0, 0(sp)
  li t0, 5
  sw t0, 4(sp)
  li t0, 6
  sw t0, 8(sp)
  li t0, 7
  sw t0, 12(sp)
  j while.cond

while.cond:
  lw t0, 12(sp)
  sw t0, 16(sp)
  lw t0, 16(sp)
  li t1, 20
  slt t0, t0, t1
  sw t0, 20(sp)
  lw t0, 20(sp)
  bnez t0, while.body
  j while.end

while.body:
  lw t0, 12(sp)
  sw t0, 24(sp)
  lw t0, 0(sp)
  sw t0, 28(sp)
  lw t0, 4(sp)
  sw t0, 32(sp)
  lw t0, 28(sp)
  lw t1, 32(sp)
  add t0, t0, t1
  sw t0, 36(sp)
  lw t0, 24(sp)
  lw t1, 36(sp)
  mul t0, t0, t1
  sw t0, 40(sp)
  lw t0, 8(sp)
  sw t0, 44(sp)
  lw t0, 40(sp)
  lw t1, 44(sp)
  div t0, t0, t1
  sw t0, 48(sp)
  lw t0, 48(sp)
  sw t0, 12(sp)
  j while.cond

while.end:
  lw t0, 0(sp)
  sw t0, 52(sp)
  lw t0, 4(sp)
  sw t0, 56(sp)
  lw t0, 52(sp)
  lw t1, 56(sp)
  add t0, t0, t1
  sw t0, 60(sp)
  lw t0, 8(sp)
  sw t0, 64(sp)
  lw t0, 60(sp)
  lw t1, 64(sp)
  add t0, t0, t1
  sw t0, 68(sp)
  lw t0, 12(sp)
  sw t0, 72(sp)
  lw t0, 68(sp)
  lw t1, 72(sp)
  add t0, t0, t1
  sw t0, 76(sp)
  lw a0, 76(sp)

done:
  addi sp, sp, 80
  li a7, 93
  ecall
