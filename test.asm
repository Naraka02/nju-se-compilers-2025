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
  lw t0, 0(t2)
  mv s0, t0
  li t1, 2
  mul s1, s0, t1
  mv t4, s1
  mv s1, t4
  la t2, g2
  lw t0, 0(t2)
  mv s0, t0
  li t1, 4
  rem s2, s0, t1
  add s0, s1, s2
  mv t4, s0
  mv s0, t4
  la t2, g3
  lw t0, 0(t2)
  mv s2, t0
  li t1, 8
  sub s1, s2, t1
  mul s2, s0, s1
  mv t4, s2
  mv s2, t4
  li t1, 3
  div s1, s2, t1
  la t2, g2
  lw t0, 0(t2)
  mv s2, t0
  add s0, s1, s2
  mv s2, s0
  mv s1, s2
  li t1, 4
  mul s3, s1, t1
  mv s0, s3
  mv s3, s0
  la t2, g1
  lw t0, 0(t2)
  mv s1, t0
  li t1, 15
  add s4, s1, t1
  sub s1, s3, s4
  mv s0, s1
  la t2, g2
  lw t0, 0(t2)
  mv s4, t0
  li t1, 1
  add s3, s4, t1
  mv s4, s0
  li t1, 6
  rem s5, s4, t1
  mul s4, s3, s5
  mv s1, s4
  mv s4, s1
  mv s5, s2
  la t2, g3
  lw t0, 0(t2)
  mv s3, t0
  li t1, 2
  mul s6, s3, t1
  rem s3, s5, s6
  li t1, 2
  mul s6, s3, t1
  add s3, s4, s6
  mv s1, s3
  mv s3, s1
  la t2, g1
  lw t0, 0(t2)
  mv s6, t0
  li t1, 1
  add s4, s6, t1
  div s6, s3, s4
  mv s1, s6
  mv s6, t4
  mv t4, s1
  li t1, 3
  rem s1, t4, t1
  li t1, 2
  mul t4, s1, t1
  mul s1, s6, t4
  mv t4, s0
  mul s0, s1, t4
  mv t4, s2
  la t2, g2
  lw t0, 0(t2)
  mv s2, t0
  li t1, 5
  mul s1, s2, t1
  add s2, t4, s1
  sub s1, s0, s2
  mv a0, s1

done:
  addi sp, sp, 0
  li a7, 93
  ecall
