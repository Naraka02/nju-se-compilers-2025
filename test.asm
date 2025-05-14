  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 4
  mv s0, t0
  li t0, 5
  mv s0, t0
  li t0, 6
  mv s0, t0
  li t0, 7
  mv s1, t0
  mv a1, s1
  li t1, 9
  mul a2, a1, t1
  mv a1, s0
  div s0, a2, a1
  mv s1, s0
  mv s0, s1
  mv a0, s0

  addi sp, sp, 0
  li a7, 93
  ecall
