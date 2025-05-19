  .text
  .globl main
main:
  addi sp, sp, -128
mainEntry:
  li t0, 20
  sw t0, 0(sp)
  li t0, 0
  sw t0, 4(sp)
  lw t0, 0(sp)
  sw t0, 12(sp)
  lw t0, 12(sp)
  li t1, 10
  rem t0, t0, t1
  sw t0, 16(sp)
  lw t0, 16(sp)
  sw t0, 8(sp)
  j while.cond

while.cond:
  lw t0, 4(sp)
  sw t0, 20(sp)
  lw t0, 20(sp)
  li t1, 20
  slt t0, t0, t1
  sw t0, 24(sp)
  lw t0, 24(sp)
  bnez t0, while.body
  j while.end

while.body:
  lw t0, 0(sp)
  sw t0, 32(sp)
  lw t0, 4(sp)
  sw t0, 36(sp)
  lw t0, 32(sp)
  lw t1, 36(sp)
  add t0, t0, t1
  sw t0, 40(sp)
  lw t0, 40(sp)
  li t1, 5
  rem t0, t0, t1
  sw t0, 44(sp)
  lw t0, 44(sp)
  sw t0, 28(sp)
  lw t0, 28(sp)
  sw t0, 48(sp)
  lw t0, 48(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 52(sp)
  lw t0, 52(sp)
  bnez t0, if.then
  j if.else

if.then:
  lw t0, 8(sp)
  sw t0, 56(sp)
  li t0, 2
  lw t1, 56(sp)
  add t0, t0, t1
  sw t0, 60(sp)
  lw t0, 60(sp)
  sw t0, 8(sp)
  j if.end18

if.else:
  lw t0, 28(sp)
  sw t0, 64(sp)
  lw t0, 64(sp)
  li t1, 1
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 68(sp)
  lw t0, 68(sp)
  bnez t0, if.then11
  j if.else16

if.then11:
  lw t0, 8(sp)
  sw t0, 72(sp)
  lw t0, 72(sp)
  li t1, 15
  slt t0, t1, t0
  sw t0, 76(sp)
  lw t0, 76(sp)
  bnez t0, if.then14
  j if.else15

if.then14:
  li a0, -1

if.else15:
  j if.end

if.end:
  j if.end17

if.else16:
  j if.end17

if.end17:
  j if.end18

if.end18:
  lw t0, 28(sp)
  sw t0, 80(sp)
  lw t0, 4(sp)
  sw t0, 84(sp)
  lw t0, 80(sp)
  lw t1, 84(sp)
  add t0, t0, t1
  sw t0, 88(sp)
  lw t0, 88(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 92(sp)
  lw t0, 92(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 100(sp)
  lw t0, 100(sp)
  bnez t0, if.then25
  j if.else27

if.then25:
  lw t0, 28(sp)
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 108(sp)
  lw t0, 108(sp)
  sw t0, 28(sp)
  j while.cond

if.else27:
  j if.end28

if.end28:
  j while.cond

while.end:
  lw t0, 8(sp)
  sw t0, 112(sp)
  lw a0, 112(sp)

done:
  addi sp, sp, 128
  li a7, 93
  ecall
