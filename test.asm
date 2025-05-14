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
  add a1, s0, s1
  addi t0, a1, 1
  mv a2, t0
  la t2, b
  lw t0, 0(t2)
  mv a2, t0
  li t0, 10
  mv a3, t0
  la t2, a
  lw a4, 0(t2)
  la t2, b
  lw a5, 0(t2)
  add a6, a4, a5
  mv a7, t1
  add s2, a6, a7
  mv s3, a3
  add s4, s2, s3
  mv a0, s4
  addi sp, sp, 0
  li a7, 93
  ecall
