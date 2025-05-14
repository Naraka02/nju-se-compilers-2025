  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 4
  mv s0, t0
  li t0, 5
  mv s1, t0
  li t0, 6
  mv a1, t0
  mv a2, s0
  mv s0, s1
  add s1, a2, s0
  mv a2, a1
  div s0, s1, a2
  mv a0, s0

  addi sp, sp, 0
  li a7, 93
  ecall
