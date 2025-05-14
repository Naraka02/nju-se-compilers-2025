  .data
g1:
  .word 3

  .data
g2:
  .word 7

  .data
g3:
  .word 11

  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:

  la t2, g1
  lw s1, 0(t2)

  li t1, 2
  mul a1, s1, t1

  mv a1, s0

  mv a1, s0

  la t2, g2
  lw a2, 0(t2)

  li t1, 4
  rem a3, a2, t1

  add a2, a1, a3

  mv a2, s0

  mv a2, s0

  la t2, g3
  lw a3, 0(t2)

  li t1, 8
  sub a1, a3, t1

  mul a3, a2, a1

  mv a3, s0

  mv a3, s0

  li t1, 3
  div a1, a3, t1

  la t2, g2
  lw a3, 0(t2)

  add a2, a1, a3


  mv a2, a1


  mv a2, a1

  li t1, 4
  mul a4, a2, t1

  mv a4, a3

  mv a2, a3

  la t2, g1
  lw a4, 0(t2)

  li t1, 15
  add a5, a4, t1

  sub a4, a2, a5

  mv a4, a3


  la t2, g2
  lw a5, 0(t2)

  li t1, 1
  add a2, a5, t1

  mv a5, a3

  li t1, 6
  rem a6, a5, t1

  mul a5, a2, a6

  mv a5, a4

  mv a5, a4

  mv a6, a1

  la t2, g3
  lw a2, 0(t2)

  li t1, 2
  mul a7, a2, t1

  rem a2, a6, a7

  li t1, 2
  mul a6, a2, t1

  add a7, a5, a6

  mv a7, a4

  mv a6, a4

  la t2, g1
  lw a5, 0(t2)

  li t1, 1
  add a7, a5, t1

  div a5, a6, a7

  mv a5, a4

  mv a5, s0

  mv a7, a4

  li t1, 3
  rem s0, a7, t1

  li t1, 2
  mul a4, s0, t1

  mul a7, a5, a4

  mv a4, a3

  mul a5, a7, a4

  mv a4, a1

  la t2, g2
  lw a7, 0(t2)

  li t1, 5
  mul a1, a7, t1

  add a7, a4, a1

  sub a4, a5, a7

  mv a0, a4

  addi sp, sp, 0
  li a7, 93
  ecall
