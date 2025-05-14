  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 2147483647
  mv s0, t0
  li t0, -2147483648
  mv s1, t0
  mv a1, s0
  mv s0, s1
  add s1, a1, s0
  mv a0, s1

  addi sp, sp, 0
  li a7, 93
  ecall
