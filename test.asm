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
  mv s5, t0
  li t1, 2
  mul s6, s5, t1
  mv fa0, s6
  mv s6, fa0
  la t2, g2
  lw t0, 0(t2)
  mv s5, t0
  li t1, 4
  rem s7, s5, t1
  add s5, s6, s7
  mv fa0, s5
  mv s5, fa0
  la t2, g3
  lw t0, 0(t2)
  mv s7, t0
  li t1, 8
  sub s6, s7, t1
  mul s7, s5, s6
  mv s0, s7
  mv s7, s0
  li t1, 3
  div s6, s7, t1
  mv t4, s6
  mv s6, t4
  la t2, g2
  lw t0, 0(t2)
  mv s7, t0
  add s5, s6, s7
  mv fa0, s5
  mv s5, fa0
  li t1, 4
  mul s7, s5, t1
  mv s1, s7
  mv s7, s1
  la t2, g1
  lw t0, 0(t2)
  mv s5, t0
  li t1, 15
  add s6, s5, t1
  sub s5, s7, s6
  mv t4, s5
  mv s5, t4
  mv fa0, s5
  la t2, g2
  lw t0, 0(t2)
  mv s5, t0
  li t1, 1
  add s6, s5, t1
  mv s1, s6
  mv s6, fa0
  li t1, 6
  rem s5, s6, t1
  mv s2, s5
  mv s5, s1
  mv s6, s2
  mul s7, s5, s6
  mv s2, s7
  mv s7, fa0
  la t2, g3
  lw t0, 0(t2)
  mv s6, t0
  li t1, 2
  mul s5, s6, t1
  rem s6, s7, s5
  li t1, 2
  mul s5, s6, t1
  mv s1, s5
  mv s5, s1
  mv s6, s2
  add s2, s5, s6
  mv s1, s2
  mv s2, s1
  la t2, g1
  lw t0, 0(t2)
  mv s1, t0
  li t1, 1
  add s6, s1, t1
  div s1, s2, s6
  mv s3, s1
  mv s1, s3
  li t1, 3
  rem s6, s1, t1
  li t1, 2
  mul s1, s6, t1
  mv s4, s1
  mv s1, s3
  mv s3, s4
  mul s4, s1, s3
  mv t4, s4
  mv s4, t4
  mv s3, fa0
  mul s1, s4, s3
  mv fa0, s1
  mv s1, s0
  la t2, g2
  lw t0, 0(t2)
  mv s3, t0
  li t1, 5
  mul s4, s3, t1
  add s3, s1, s4
  mv s0, s3
  mv s3, fa0
  mv fa0, s0
  sub s0, s3, fa0
  mv t4, s0
  mv s0, t4
  mv a0, s0

done:
  addi sp, sp, 0
  li a7, 93
  ecall
