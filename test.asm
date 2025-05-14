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
  mv s0, t1
  la t2, a
  lw s1, 0(t2)
  add a0, s0, s1
  addi t0, a0, 1
  mv a1, t0
  la t2, b
  lw t0, 0(t2)
  mv a1, t0
  li t0, 10
  mv a2, t0
  la t2, a
  lw a3, 0(t2)
  la t2, b
  lw a4, 0(t2)
  add a5, a3, a4
  mv a6, t1
  add a7, a5, a6
  mv s2, a2
  add s3, a7, s2
  mv a0, s3
  addi sp, sp, 0
  li a7, 93
  ecall
