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
  mv t2, t1
  la t0, a
  mv s0, t0
  add s1, t2, s0
  addi t0, s1, 1
  mv a0, t0
  sw b, a0
  li t0, 10
  mv a1, t0
  la t0, a
  mv a2, t0
  la t0, b
  mv a3, t0
  add a4, a2, a3
  mv a5, t1
  add a6, a4, a5
  mv a7, a1
  add s2, a6, a7
  mv a0, s2
  addi sp, sp, 0
  li a7, 93
  ecall
