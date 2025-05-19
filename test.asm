  .text
  .globl main
main:
  addi sp, sp, -112
mainEntry:
  li t0, 5
  sw t0, 0(sp)
  li t0, 10
  sw t0, 4(sp)
  li t0, 0
  sw t0, 8(sp)
  li t0, 1
  sw t0, 12(sp)
  li t0, 0
  sw t0, 16(sp)
  j while.cond

while.cond:
  lw t0, 16(sp)
  sw t0, 20(sp)
  lw t0, 20(sp)
  li t1, 5
  slt t0, t0, t1
  sw t0, 24(sp)
  lw t0, 24(sp)
  bnez t0, while.body
  j while.end

while.body:
  lw t0, 8(sp)
  sw t0, 28(sp)
  lw t0, 4(sp)
  sw t0, 32(sp)
  lw t0, 28(sp)
  lw t1, 32(sp)
  sub t0, t0, t1
  sw t0, 36(sp)
  lw t0, 8(sp)
  sw t0, 40(sp)
  lw t0, 40(sp)
  li t1, -1
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 44(sp)
  lw t0, 44(sp)
  bnez t0, if.then
  j if.else

if.then:
  lw t0, 12(sp)
  sw t0, 48(sp)
  li t0, 3
  lw t1, 48(sp)
  add t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 12(sp)
  j if.end12

if.else:
  lw t0, 8(sp)
  sw t0, 56(sp)
  lw t0, 56(sp)
  li t1, -2
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 60(sp)
  lw t0, 60(sp)
  bnez t0, if.then8
  j if.else11

if.then8:
  lw t0, 12(sp)
  sw t0, 64(sp)
  lw t0, 64(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 12(sp)
  j if.end

if.else11:
  li t0, 0
  sw t0, 12(sp)
  j if.end

if.end:
  j if.end12

if.end12:
  lw t0, 12(sp)
  sw t0, 72(sp)
  lw t0, 72(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 76(sp)
  lw t0, 76(sp)
  bnez t0, if.then15
  j if.else16

if.then15:
  li t0, 5
  sw t0, 16(sp)
  j if.end17

if.else16:
  j if.end17

if.end17:
  lw t0, 16(sp)
  sw t0, 80(sp)
  lw t0, 80(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 16(sp)
  j while.cond

while.end:
  lw t0, 8(sp)
  sw t0, 88(sp)
  lw t0, 12(sp)
  sw t0, 92(sp)
  lw t0, 88(sp)
  lw t1, 92(sp)
  add t0, t0, t1
  sw t0, 96(sp)
  lw a0, 96(sp)

done:
  addi sp, sp, 112
  li a7, 93
  ecall
