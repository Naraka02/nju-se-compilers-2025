  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 2147483647
  mv s0, t0
  la t2, 2147483649
  lw t0, 0(t2)
  mv s1, t0
  mv s0, s0
  mv s1, s1
  add s0, s0, s1
  mv a0, s0
  addi sp, sp, 0
  li a7, 93
  ecall
