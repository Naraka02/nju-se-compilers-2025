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
  mv s0, t0
  mv s1, s0
  la t2, a
  lw a1, 0(t2)
  add a2, s1, a1
  li t1, 1
  add a3, a2, t1
  la t2, b
  lw t0, 0(t2)
  mv a3, t0
  li t0, 10
  mv a4, t0
  la t2, a
  lw a5, 0(t2)
  la t2, b
  lw a6, 0(t2)
  add a7, a5, a6
  mv s2, s0
  add s3, a7, s2
  mv s4, a4
  add s5, s3, s4
  mv a0, s5
  addi sp, sp, 0
  li a7, 93
  ecall
