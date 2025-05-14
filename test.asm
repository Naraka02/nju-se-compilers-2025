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
  sw t1, 3
  mv s0, t1
  la t0, a
  mv s1, t0
  add a0, s0, s1
  addi t0, a0, 1
  mv a1, t0
  la t2, b
  sw a1, 0(t2)
  sw a2, 10
  la t0, a
  mv a3, t0
  la t0, b
  mv a4, t0
  add a5, a3, a4
  mv a6, t1
  add a7, a5, a6
  mv s2, a2
  add s3, a7, s2
  mv a0, s3
  addi sp, sp, 0
  li a7, 93
  ecall
