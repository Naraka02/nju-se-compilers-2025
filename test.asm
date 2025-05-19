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
  mv s6, t0
  li t1, 2
  mul s7, s6, t1
  mv t4, s7
  mv s7, t4
  la t2, g2
  lw t0, 0(t2)
  mv s6, t0
  li t1, 4
  rem s8, s6, t1
  add s6, s7, s8
  mv t4, s6
  mv s6, t4
  la t2, g3
  lw t0, 0(t2)
  mv s8, t0
  li t1, 8
  sub s7, s8, t1
  mul s8, s6, s7
  mv s1, s8
  mv s8, s1
  li t1, 3
  div s7, s8, t1
  mv s0, s7
  mv s7, s0
  la t2, g2
  lw t0, 0(t2)
  mv s8, t0
  add s6, s7, s8
  mv t4, s6
  mv s6, t4
  li t1, 4
  mul s8, s6, t1
  mv s2, s8
  mv s8, s2
  la t2, g1
  lw t0, 0(t2)
  mv s6, t0
  li t1, 15
  add s7, s6, t1
  sub s6, s8, s7
  mv s0, s6
  mv s6, s0
  mv t4, s6
  la t2, g2
  lw t0, 0(t2)
  mv s6, t0
  li t1, 1
  add s7, s6, t1
  mv s2, s7
  mv s7, t4
  li t1, 6
  rem s6, s7, t1
  mv s3, s6
  mv s6, s2
  mv s7, s3
  mul s8, s6, s7
  mv s3, s8
  mv s8, t4
  la t2, g3
  lw t0, 0(t2)
  mv s7, t0
  li t1, 2
  mul s6, s7, t1
  rem s7, s8, s6
  li t1, 2
  mul s6, s7, t1
  mv s2, s6
  mv s6, s2
  mv s7, s3
  add s3, s6, s7
  mv s2, s3
  mv s3, s2
  la t2, g1
  lw t0, 0(t2)
  mv s2, t0
  li t1, 1
  add s7, s2, t1
  div s2, s3, s7
  mv s4, s2
  mv s2, s4
  li t1, 3
  rem s7, s2, t1
  li t1, 2
  mul s2, s7, t1
  mv s5, s2
  mv s2, s4
  mv s4, s5
  mul s5, s2, s4
  mv s0, s5
  mv s5, s0
  mv s4, t4
  mul s2, s5, s4
  mv t4, s2
  mv s2, s1
  la t2, g2
  lw t0, 0(t2)
  mv s4, t0
  li t1, 5
  mul s5, s4, t1
  add s4, s2, s5
  mv s1, s4
  mv s4, t4
  mv t4, s1
  sub s1, s4, t4
  mv s0, s1
  mv s1, s0
  mv a0, s1

done:
  addi sp, sp, 0
  li a7, 93
  ecall
