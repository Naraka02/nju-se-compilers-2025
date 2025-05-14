  .data
a:
  .word 1

  .data
b:
  .word 0

  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 3
  mv t1, t0
  sw t1, s0
  la t2, a
  lw dest, 0(t2)
  add a0, s0, s1
  addi t0, a0, 1
  mv a1, t0
  la t2, b
  lw t0, 0(t2)
  mv a1, t0
  li t0, 10
  mv a2, t0
  la t2, a
  lw dest, 0(t2)
  la t2, b
  lw dest, 0(t2)
  add a5, a3, a4
  sw t1, a6
  add a7, a5, a6
  sw a2, s2
  add s3, a7, s2
  mv a0, s3
  addi sp, sp, 0
  li a7, 93
  ecall
