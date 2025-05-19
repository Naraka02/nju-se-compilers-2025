  .data
gc1:
  .word 2

  .data
gc2:
  .word 5

  .data
gc3:
  .word 7

  .data
g1:
  .word 3

  .data
g2:
  .word 11

  .data
g3:
  .word 13

  .data
g4:
  .word 17

  .text
  .globl main
main:
  addi sp, sp, -48
mainEntry:
  la t0, gc1
  lw t0, 0(t0)
  mv t3, t0
  li t1, 3
  mul t4, t3, t1
  la t0, g1
  lw t0, 0(t0)
  mv t3, t0
  add s0, t4, t3
  mv t2, s0
  la t0, g2
  lw t0, 0(t0)
  mv s0, t0
  li t1, 6
  rem t3, s0, t1
  la t0, gc2
  lw t0, 0(t0)
  mv s0, t0
  mul t4, t3, s0
  mv s0, t4
  mv t3, t2
  li t1, 8
  mul s1, t3, t1
  mv t4, s1
  mv t3, s0
  la t0, g3
  lw t0, 0(t0)
  mv s2, t0
  add s3, t3, s2
  li t1, 4
  div s2, s3, t1
  mv s1, s2
  mv s2, t4
  la t0, g4
  lw t0, 0(t0)
  mv s3, t0
  sub t3, s2, s3
  mv s3, t3
  mv s2, s3
  li t1, 128
  rem s4, s2, t1
  mv s2, t2
  add s5, s4, s2
  mv t3, s5
  la t0, gc2
  lw t0, 0(t0)
  mv s2, t0
  li t1, 3
  mul s4, s2, t1
  mv s2, t3
  li t1, 8
  div s6, s2, t1
  sub s2, s4, s6
  mv s5, s2
  mv s6, s5
  li t0, 0
  sub s4, t0, s6
  la t0, g1
  lw t0, 0(t0)
  mv s6, t0
  la t0, gc1
  lw t0, 0(t0)
  mv s7, t0
  add s8, s6, s7
  mul s7, s4, s8
  mv s2, s7
  mv s8, s2
  la t0, g2
  lw t0, 0(t0)
  mv s4, t0
  li t1, 2
  mul s6, s4, t1
  add s4, s8, s6
  mv s7, s4
  mv s4, s7
  li t1, 20
  rem s6, s4, t1
  li t1, 3
  mul s4, s6, t1
  mv s6, s4
  mv s8, s6
  li t1, 4
  mul s9, s8, t1
  li t1, 3
  add s8, s9, t1
  mv s4, s8
  la t0, g3
  lw t0, 0(t0)
  mv s9, t0
  li t1, 5
  mul s10, s9, t1
  mv s9, s4
  li t1, 7
  div s11, s9, t1
  sub s9, s10, s11
  mv s11, s3
  li t1, 10
  rem s10, s11, t1
  li t1, 2
  mul s11, s10, t1
  add s10, s9, s11
  mv s8, s10
  mv s10, s8
  la t0, gc1
  lw t0, 0(t0)
  mv s11, t0
  mul s9, s10, s11
  mv s11, s9
  mv s10, s11
  li t1, 2
  mul a0, s10, t1
  li t1, 31
  add s10, a0, t1
  mv s9, s10
  mv a0, s9
  li t1, 50
  rem a1, a0, t1
  la t0, gc3
  lw t0, 0(t0)
  mv a0, t0
  add a2, a1, a0
  li t1, 32
  rem a0, a2, t1
  li t1, 3
  mul a2, a0, t1
  mv s10, a2
  mv a0, s10
  li t1, 8
  mul a1, a0, t1
  li t1, 17
  sub a0, a1, t1
  mv a2, a0
  mv a1, a2
  li t1, 10
  div a3, a1, t1
  mv a1, s0
  li t1, 7
  rem a4, a1, t1
  add a1, a3, a4
  mv a0, a1
  mv a1, a0
  li t1, 4
  mul a4, a1, t1
  li t1, 97
  rem a1, a4, t1
  mv a4, a1
  mv a3, a4
  la t0, gc3
  lw t0, 0(t0)
  mv a5, t0
  mul a6, a3, a5
  la t0, g4
  lw t0, 0(t0)
  mv a5, t0
  li t1, 6
  rem a3, a5, t1
  li t1, 5
  mul a5, a3, t1
  add a3, a6, a5
  mv a1, a3
  mv a3, a1
  li t1, 256
  rem a5, a3, t1
  li t1, 1
  add a3, a5, t1
  mv a5, a3
  mv a6, a5
  li t1, 2
  mul a7, a6, t1
  li t1, 1
  add a6, a7, t1
  li t1, 3
  div a7, a6, t1
  mv a3, a7
  mv a6, a3
  li t1, 50
  rem t5, a6, t1
  li t1, 3
  mul a6, t5, t1
  la t0, g1
  lw t0, 0(t0)
  mv t5, t0
  li t1, 16
  mul t6, t5, t1
  add t5, a6, t6
  mv a7, t5
  mv t5, a7
  mv t6, s2
  add a6, t5, t6
  sw a6, 12(sp)
  lw t0, 12(sp)
  mv t5, t0
  li t1, 8
  mul a6, t5, t1
  li t1, 255
  sub t5, a6, t1
  sw t5, 0(sp)
  lw t0, 0(sp)
  mv a6, t0
  li t1, 100
  rem t5, a6, t1
  li t1, 5
  mul a6, t5, t1
  li t1, 26
  add t5, a6, t1
  sw t5, 4(sp)
  lw t0, 4(sp)
  mv a6, t0
  li t1, 5
  mul t5, a6, t1
  sw t5, 8(sp)
  lw t0, 8(sp)
  mv t5, t0
  la t0, g2
  lw t0, 0(t0)
  mv a6, t0
  li t1, 2
  mul t6, a6, t1
  sub a6, t5, t6
  sw a6, 20(sp)
  lw t0, 20(sp)
  mv t5, t0
  la t0, gc2
  lw t0, 0(t0)
  mv a6, t0
  li t1, 3
  rem t6, a6, t1
  li t1, 2
  add a6, t6, t1
  div t6, t5, a6
  sw t6, 16(sp)
  mv t6, t2
  mv a6, s7
  add t5, t6, a6
  mv a6, a1
  add t6, t5, a6
  li t1, 97
  rem a6, t6, t1
  sw a6, 36(sp)
  lw t0, 36(sp)
  mv t5, t0
  li t1, 4
  mul a6, t5, t1
  li t1, 13
  rem t5, a6, t1
  li t0, 34
  add a6, t0, t5
  sw a6, 24(sp)
  lw t0, 16(sp)
  mv a6, t0
  li t1, 50
  rem t5, a6, t1
  li t1, 3
  mul a6, t5, t1
  sw a6, 32(sp)
  lw t0, 24(sp)
  mv a6, t0
  li t1, 7
  mul t5, a6, t1
  lw t0, 32(sp)
  mv a6, t0
  add t6, t5, a6
  sw t6, 28(sp)
  lw t0, 28(sp)
  mv t6, t0
  li t1, 256
  add a6, t6, t1
  sw a6, 28(sp)
  lw t0, 28(sp)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  li t1, 3
  add t6, t5, t1
  sw t6, 44(sp)
  lw t0, 44(sp)
  mv t6, t0
  li t1, 1000
  rem t5, t6, t1
  li t1, 2
  mul t6, t5, t1
  sw t6, 40(sp)
  la t0, gc1
  lw t0, 0(t0)
  mv t6, t0
  la t0, gc2
  lw t0, 0(t0)
  mv t5, t0
  add a6, t6, t5
  la t0, gc3
  lw t0, 0(t0)
  mv t5, t0
  add t6, a6, t5
  la t0, g1
  lw t0, 0(t0)
  mv t5, t0
  add a6, t6, t5
  la t0, g2
  lw t0, 0(t0)
  mv t5, t0
  add t6, a6, t5
  la t0, g3
  lw t0, 0(t0)
  mv t5, t0
  add a6, t6, t5
  la t0, g4
  lw t0, 0(t0)
  mv t5, t0
  add t6, a6, t5
  mv t5, t2
  add t2, t6, t5
  mv t5, s0
  add s0, t2, t5
  mv t5, t4
  add t4, s0, t5
  mv t5, s1
  add s1, t4, t5
  mv t5, s3
  add s3, s1, t5
  mv t5, t3
  add t3, s3, t5
  mv t5, s5
  add s5, t3, t5
  mv t5, s2
  add s2, s5, t5
  mv t5, s7
  add s7, s2, t5
  mv t5, s6
  add s6, s7, t5
  mv t5, s4
  add s4, s6, t5
  mv t5, s8
  add s8, s4, t5
  mv t5, s11
  add s11, s8, t5
  mv t5, s9
  add s9, s11, t5
  mv t5, s10
  add s10, s9, t5
  mv t5, a2
  add a2, s10, t5
  mv t5, a0
  add a0, a2, t5
  mv t5, a4
  add a4, a0, t5
  mv t5, a1
  add a1, a4, t5
  mv t5, a5
  add a5, a1, t5
  mv t5, a3
  add a3, a5, t5
  mv t5, a7
  add a7, a3, t5
  lw t0, 12(sp)
  mv t5, t0
  add a3, a7, t5
  lw t0, 0(sp)
  mv t5, t0
  add a7, a3, t5
  lw t0, 4(sp)
  mv t5, t0
  add a3, a7, t5
  lw t0, 8(sp)
  mv t5, t0
  add a7, a3, t5
  lw t0, 20(sp)
  mv t5, t0
  add a3, a7, t5
  lw t0, 16(sp)
  mv t5, t0
  add a7, a3, t5
  lw t0, 36(sp)
  mv t5, t0
  add a3, a7, t5
  lw t0, 24(sp)
  mv t5, t0
  add a7, a3, t5
  lw t0, 32(sp)
  mv t5, t0
  add a3, a7, t5
  lw t0, 28(sp)
  mv t5, t0
  add a7, a3, t5
  lw t0, 44(sp)
  mv t5, t0
  add a3, a7, t5
  lw t0, 40(sp)
  mv t5, t0
  add a7, a3, t5
  mv a0, a7

done:
  addi sp, sp, 48
  li a7, 93
  ecall
