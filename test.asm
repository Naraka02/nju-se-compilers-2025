  .data
x:
  .word 56

  .data
y:
  .word 98

  .text
  .globl main
main:
  addi sp, sp, -80
mainEntry:
  la t2, x
  lw t0, 0(t2)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 0(sp)
  la t2, y
  lw t0, 0(t2)
  sw t0, 12(sp)
  lw t0, 12(sp)
  sw t0, 8(sp)
  j while.cond

while.cond:
  lw t0, 8(sp)
  sw t0, 16(sp)
  lw t0, 16(sp)
  li t1, 0
  sub t0, t0, t1
  snez t0, t0
  sw t0, 20(sp)
  lw t0, 20(sp)
  bnez t0, while.body
  j while.end

while.body:
  lw t0, 0(sp)
  sw t0, 24(sp)
  la t2, x
  lw t0, 0(t2)
  sw t0, 28(sp)
  lw t0, 24(sp)
  lw t1, 28(sp)
  add t0, t0, t1
  sw t0, 32(sp)
  lw t0, 8(sp)
  sw t0, 36(sp)
  lw t0, 32(sp)
  lw t1, 36(sp)
  slt t0, t1, t0
  sw t0, 40(sp)
  lw t0, 40(sp)
  bnez t0, if.then
  j if.else

if.then:
  lw t0, 0(sp)
  sw t0, 44(sp)
  lw t0, 8(sp)
  sw t0, 48(sp)
  lw t0, 44(sp)
  lw t1, 48(sp)
  sub t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 0(sp)
  j if.end

if.else:
  lw t0, 8(sp)
  sw t0, 56(sp)
  lw t0, 0(sp)
  sw t0, 60(sp)
  lw t0, 56(sp)
  lw t1, 60(sp)
  sub t0, t0, t1
  sw t0, 64(sp)
  lw t0, 64(sp)
  sw t0, 8(sp)
  j if.end

if.end:
  j while.cond

while.end:
  lw t0, 0(sp)
  sw t0, 72(sp)
  lw t0, 72(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 76(sp)
  lw a0, 76(sp)

done:
  addi sp, sp, 80
  li a7, 93
  ecall
