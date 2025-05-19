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
  mv s3, t0
  li t1, 2
  mul s4, s3, t1
  mv ra, s4
  mv s4, ra
  la t2, g2
  lw t0, 0(t2)
  mv s3, t0
  li t1, 4
  rem s5, s3, t1
  add s3, s4, s5
  mv ra, s3
  mv s3, ra
  la t2, g3
  lw t0, 0(t2)
  mv s5, t0
  li t1, 8
  sub s4, s5, t1
  mul s5, s3, s4
  mv tp, s5
  mv s5, tp
  li t1, 3
  div s4, s5, t1
  mv gp, s4
  mv s4, gp
  la t2, g2
  lw t0, 0(t2)
  mv s5, t0
  add s3, s4, s5
  mv ra, s3
  mv s3, ra
  li t1, 4
  mul s5, s3, t1
  mv t4, s5
  mv s5, t4
  la t2, g1
  lw t0, 0(t2)
  mv s3, t0
  li t1, 15
  add s4, s3, t1
  sub s3, s5, s4
  mv gp, s3
  mv s3, gp
  mv ra, s3
  la t2, g2
  lw t0, 0(t2)
  mv s3, t0
  li t1, 1
  add s4, s3, t1
  mv t4, s4
  mv s4, ra
  li t1, 6
  rem s3, s4, t1
  mv s0, s3
  mv s3, t4
  mv s4, s0
  mul s5, s3, s4
  mv s0, s5
  mv s5, ra
  la t2, g3
  lw t0, 0(t2)
  mv s4, t0
  li t1, 2
  mul s3, s4, t1
  rem s4, s5, s3
  li t1, 2
  mul s3, s4, t1
  mv t4, s3
  mv s3, t4
  mv s4, s0
  add s0, s3, s4
  mv t4, s0
  mv s0, t4
  la t2, g1
  lw t0, 0(t2)
  mv t4, t0
  li t1, 1
  add s4, t4, t1
  div t4, s0, s4
  mv s1, t4
  mv t4, s1
  li t1, 3
  rem s4, t4, t1
  li t1, 2
  mul t4, s4, t1
  mv s2, t4
  mv t4, s1
  mv s1, s2
  mul s2, t4, s1
  mv gp, s2
  mv s2, gp
  mv s1, ra
  mul t4, s2, s1
  mv ra, t4
  mv t4, tp
  la t2, g2
  lw t0, 0(t2)
  mv s1, t0
  li t1, 5
  mul s2, s1, t1
  add s1, t4, s2
  mv tp, s1
  mv s1, ra
  mv ra, tp
  sub tp, s1, ra
  mv gp, tp
  mv tp, gp
  mv a0, tp

done:
  addi sp, sp, 0
  li a7, 93
  ecall
