  .text
  .globl main
main:
  addi sp, sp, -144
mainEntry:
  li t0, 10
  sw t0, 0(sp)
  li t0, 20000
  sw t0, 4(sp)
  li t0, 0
  sw t0, 8(sp)
  li t0, 0
  sw t0, 12(sp)
  j while.cond

while.cond:
  lw t0, 12(sp)
  sw t0, 16(sp)
  lw t0, 0(sp)
  sw t0, 20(sp)
  lw t0, 16(sp)
  lw t1, 20(sp)
  slt t0, t0, t1
  sw t0, 24(sp)
  lw t0, 24(sp)
  bnez t0, while.body
  j while.end40

while.body:
  lw t0, 12(sp)
  sw t0, 32(sp)
  lw t0, 32(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 36(sp)
  lw t0, 36(sp)
  sw t0, 28(sp)
  j while.cond3

while.cond3:
  lw t0, 28(sp)
  sw t0, 40(sp)
  lw t0, 4(sp)
  sw t0, 44(sp)
  lw t0, 40(sp)
  lw t1, 44(sp)
  slt t0, t0, t1
  sw t0, 48(sp)
  lw t0, 48(sp)
  bnez t0, while.body7
  j while.end

while.body7:
  lw t0, 28(sp)
  sw t0, 52(sp)
  lw t0, 52(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 56(sp)
  lw t0, 56(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 60(sp)
  lw t0, 60(sp)
  bnez t0, if.then
  j if.else15

if.then:
  lw t0, 28(sp)
  sw t0, 64(sp)
  lw t0, 8(sp)
  sw t0, 68(sp)
  lw t0, 64(sp)
  lw t1, 68(sp)
  add t0, t0, t1
  sw t0, 72(sp)
  lw t0, 72(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 76(sp)
  lw t0, 76(sp)
  li t1, 1000
  slt t0, t1, t0
  sw t0, 80(sp)
  lw t0, 80(sp)
  bnez t0, if.then14
  j if.else

if.then14:
  j while.end

if.else:
  j if.end

if.end:
  j if.end26

if.else15:
  lw t0, 4(sp)
  sw t0, 84(sp)
  lw t0, 84(sp)
  li t1, 2
  rem t0, t0, t1
  sw t0, 88(sp)
  lw t0, 88(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 92(sp)
  lw t0, 92(sp)
  bnez t0, if.then19
  j if.else22

if.then19:
  lw t0, 28(sp)
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 100(sp)
  lw t0, 100(sp)
  sw t0, 28(sp)
  j if.end25

if.else22:
  lw t0, 28(sp)
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t1, 2
  add t0, t0, t1
  sw t0, 108(sp)
  lw t0, 108(sp)
  sw t0, 28(sp)
  j if.end25

if.end25:
  j if.end26

if.end26:
  lw t0, 12(sp)
  sw t0, 112(sp)
  lw t0, 112(sp)
  li t1, 5
  rem t0, t0, t1
  sw t0, 116(sp)
  lw t0, 116(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 120(sp)
  lw t0, 120(sp)
  bnez t0, if.then30
  j if.else31

if.then30:
  j while.cond3

if.else31:
  j if.end32

if.end32:
  j while.cond3

while.end:
  lw t0, 28(sp)
  sw t0, 124(sp)
  lw t0, 124(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 128(sp)
  lw t0, 128(sp)
  bnez t0, if.then35
  j if.else36

if.then35:
  li t0, 0
  sw t0, 28(sp)
  j if.end37

if.else36:
  j if.end37

if.end37:
  lw t0, 12(sp)
  sw t0, 132(sp)
  lw t0, 132(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 136(sp)
  lw t0, 136(sp)
  sw t0, 12(sp)
  j while.cond

while.end40:
  lw t0, 8(sp)
  sw t0, 140(sp)
  lw a0, 140(sp)

done:
  addi sp, sp, 144
  li a7, 93
  ecall
