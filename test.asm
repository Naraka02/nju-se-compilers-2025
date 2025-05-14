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
  addi sp, sp, -160
mainEntry:
  la t2, gc1
  lw t0, 0(t2)
  mv s1, t0
  li t1, 3
  mul a1, s1, t1
  la t2, g1
  lw t0, 0(t2)
  mv s1, t0
  add a2, a1, s1
  mv s0, a2
  la t2, g2
  lw t0, 0(t2)
  mv a2, t0
  li t1, 6
  rem s1, a2, t1
  la t2, gc2
  lw t0, 0(t2)
  mv a2, t0
  mul a1, s1, a2
  mv s1, a1
  mv a1, s0
  li t1, 8
  mul a3, a1, t1
  mv a2, a3
  mv a3, s1
  la t2, g3
  lw t0, 0(t2)
  mv a4, t0
  add a5, a3, a4
  li t1, 4
  div a3, a5, t1
  mv a1, a3
  mv a3, a2
  la t2, g4
  lw t0, 0(t2)
  mv a5, t0
  sub a4, a3, a5
  mv a3, a4
  mv a4, a3
  li t1, 128
  rem a6, a4, t1
  mv a4, s0
  add a7, a6, a4
  mv a5, a7
  la t2, gc2
  lw t0, 0(t2)
  mv a4, t0
  li t1, 3
  mul a6, a4, t1
  mv a4, a5
  li t1, 8
  div s2, a4, t1
  sub a4, a6, s2
  mv a7, a4
  mv s2, a7
  li t0, 0
  sub a6, t0, s2
  la t2, g1
  lw t0, 0(t2)
  mv s2, t0
  la t2, gc1
  lw t0, 0(t2)
  mv s3, t0
  add s4, s2, s3
  mul s2, a6, s4
  mv a4, s2
  mv a6, a4
  la t2, g2
  lw t0, 0(t2)
  mv s2, t0
  li t1, 2
  mul s3, s2, t1
  add s2, a6, s3
  mv s4, s2
  mv s2, s4
  li t1, 20
  rem s3, s2, t1
  li t1, 3
  mul s2, s3, t1
  mv s3, s2
  mv a6, s3
  li t1, 4
  mul s5, a6, t1
  li t1, 3
  add a6, s5, t1
  mv s2, a6
  la t2, g3
  lw t0, 0(t2)
  mv a6, t0
  li t1, 5
  mul s6, a6, t1
  mv a6, s2
  li t1, 7
  div s7, a6, t1
  sub a6, s6, s7
  mv s6, a3
  li t1, 10
  rem s7, s6, t1
  li t1, 2
  mul s6, s7, t1
  add s7, a6, s6
  mv s5, s7
  mv s7, s5
  la t2, gc1
  lw t0, 0(t2)
  mv s6, t0
  mul a6, s7, s6
  mv s7, a6
  mv a6, s7
  li t1, 2
  mul s8, a6, t1
  li t1, 31
  add a6, s8, t1
  mv s6, a6
  mv a6, s6
  li t1, 50
  rem s9, a6, t1
  la t2, gc3
  lw t0, 0(t2)
  mv a6, t0
  add s10, s9, a6
  li t1, 32
  rem s9, s10, t1
  li t1, 3
  mul a6, s9, t1
  mv s8, a6
  mv s9, s8
  li t1, 8
  mul s10, s9, t1
  li t1, 17
  sub s9, s10, t1
  mv a6, s9
  mv s9, a6
  li t1, 10
  div s11, s9, t1
  mv s9, s1
  li t1, 7
  rem t3, s9, t1
  add s9, s11, t3
  mv s10, s9
  mv s9, s10
  li t1, 4
  mul t3, s9, t1
  li t1, 97
  rem s9, t3, t1
  mv t3, s9
  mv s11, t3
  la t2, gc3
  lw t0, 0(t2)
  mv t4, t0
  mul t5, s11, t4
  la t2, g4
  lw t0, 0(t2)
  mv s11, t0
  li t1, 6
  rem t4, s11, t1
  li t1, 5
  mul s11, t4, t1
  add t4, t5, s11
  mv s9, t4
  mv t4, s9
  li t1, 256
  rem s11, t4, t1
  li t1, 1
  add t4, s11, t1
  mv s11, t4
  mv t5, s11
  li t1, 2
  mul t6, t5, t1
  li t1, 1
  add t5, t6, t1
  li t1, 3
  div t6, t5, t1
  sw t6, 4(sp)
  lw t0, 4(sp)
  mv t6, t0
  li t1, 50
  rem t5, t6, t1
  li t1, 3
  mul t6, t5, t1
  la t2, g1
  lw t0, 0(t2)
  mv t5, t0
  li t1, 16
  mul t4, t5, t1
  add t5, t6, t4
  sw t5, 0(sp)
  lw t0, 0(sp)
  mv t5, t0
  mv t4, a4
  add t6, t5, t4
  sw t6, 20(sp)
  lw t0, 20(sp)
  mv t6, t0
  li t1, 8
  mul t4, t6, t1
  li t1, 255
  sub t6, t4, t1
  sw t6, 8(sp)
  lw t0, 8(sp)
  mv t6, t0
  li t1, 100
  rem t4, t6, t1
  li t1, 5
  mul t6, t4, t1
  li t1, 26
  add t4, t6, t1
  sw t4, 12(sp)
  lw t0, 12(sp)
  mv t4, t0
  li t1, 5
  mul t6, t4, t1
  sw t6, 16(sp)
  lw t0, 16(sp)
  mv t4, t0
  la t2, g2
  lw t0, 0(t2)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sub t6, t4, t5
  sw t6, 40(sp)
  lw t0, 40(sp)
  mv t6, t0
  la t2, gc2
  lw t0, 0(t2)
  mv t5, t0
  li t1, 3
  rem t0, t5, t1
  sw t0, 28(sp)
  lw t0, 28(sp)
  li t1, 2
  add t0, t0, t1
  sw t0, 32(sp)
  lw t1, 32(sp)
  div t0, t6, t1
  sw t0, 36(sp)
  lw t0, 36(sp)
  sw t0, 24(sp)
  mv t6, s0
  mv t5, s4
  add t4, t6, t5
  mv t6, s9
  add t5, t4, t6
  li t1, 97
  rem t4, t5, t1
  mv t6, t4
  mv t4, t6
  li t1, 4
  mul t5, t4, t1
  li t1, 13
  rem t4, t5, t1
  li t0, 34
  add t5, t0, t4
  sw t5, 44(sp)
  lw t0, 24(sp)
  mv t4, t0
  li t1, 50
  rem t5, t4, t1
  li t1, 3
  mul t4, t5, t1
  mv t5, t4
  lw t0, 44(sp)
  mv t4, t0
  li t1, 7
  mul t0, t4, t1
  sw t0, 52(sp)
  sw t5, 56(sp)
  lw t0, 52(sp)
  lw t1, 56(sp)
  add t0, t0, t1
  sw t0, 60(sp)
  lw t0, 60(sp)
  sw t0, 48(sp)
  lw t0, 48(sp)
  sw t0, 64(sp)
  lw t0, 64(sp)
  li t1, 256
  add t0, t0, t1
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 48(sp)
  lw t0, 48(sp)
  sw t0, 76(sp)
  lw t0, 76(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 80(sp)
  lw t0, 80(sp)
  li t1, 3
  add t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 72(sp)
  lw t0, 72(sp)
  sw t0, 88(sp)
  lw t0, 88(sp)
  li t1, 1000
  rem t0, t0, t1
  sw t0, 92(sp)
  lw t0, 92(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 96(sp)
  lw t0, 96(sp)
  sw t0, 100(sp)
  la t2, gc1
  lw t0, 0(t2)
  sw t0, 104(sp)
  la t2, gc2
  lw t0, 0(t2)
  sw t0, 108(sp)
  lw t0, 104(sp)
  lw t1, 108(sp)
  add t0, t0, t1
  sw t0, 112(sp)
  la t2, gc3
  lw t0, 0(t2)
  sw t0, 116(sp)
  lw t0, 112(sp)
  lw t1, 116(sp)
  add t0, t0, t1
  sw t0, 120(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 124(sp)
  lw t0, 120(sp)
  lw t1, 124(sp)
  add t0, t0, t1
  sw t0, 128(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 132(sp)
  lw t0, 128(sp)
  lw t1, 132(sp)
  add t0, t0, t1
  sw t0, 136(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 140(sp)
  lw t0, 136(sp)
  lw t1, 140(sp)
  add t0, t0, t1
  sw t0, 144(sp)
  la t2, g4
  lw t0, 0(t2)
  sw t0, 148(sp)
  lw t0, 144(sp)
  lw t1, 148(sp)
  add t0, t0, t1
  sw t0, 152(sp)
  sw s0, 156(sp)
  lw t0, 152(sp)
  lw t1, 156(sp)
  add s0, t0, t1
  mv t4, s1
  add s1, s0, t4
  mv s0, a2
  add t4, s1, s0
  mv s0, a1
  add s1, t4, s0
  mv s0, a3
  add t4, s1, s0
  mv s0, a5
  add s1, t4, s0
  mv s0, a7
  add t4, s1, s0
  mv s0, a4
  add s1, t4, s0
  mv s0, s4
  add t4, s1, s0
  mv s0, s3
  add s1, t4, s0
  mv s0, s2
  add t4, s1, s0
  mv s0, s5
  add s1, t4, s0
  mv s0, s7
  add t4, s1, s0
  mv s0, s6
  add s1, t4, s0
  mv s0, s8
  add t4, s1, s0
  mv s0, a6
  add s1, t4, s0
  mv s0, s10
  add t4, s1, s0
  mv s0, t3
  add s1, t4, s0
  mv s0, s9
  add t4, s1, s0
  mv s0, s11
  add s1, t4, s0
  lw t0, 4(sp)
  mv s0, t0
  add t4, s1, s0
  lw t0, 0(sp)
  mv s1, t0
  add s0, t4, s1
  lw t0, 20(sp)
  mv t4, t0
  add s1, s0, t4
  lw t0, 8(sp)
  mv s0, t0
  add t4, s1, s0
  lw t0, 12(sp)
  mv s1, t0
  add s0, t4, s1
  lw t0, 16(sp)
  mv t4, t0
  add s1, s0, t4
  lw t0, 40(sp)
  mv s0, t0
  add t4, s1, s0
  lw t0, 24(sp)
  mv s1, t0
  add s0, t4, s1
  mv t4, t6
  add s1, s0, t4
  lw t0, 44(sp)
  mv t4, t0
  add s0, s1, t4
  mv s1, t5
  add t4, s0, s1
  lw t0, 48(sp)
  mv s1, t0
  add s0, t4, s1
  lw t0, 72(sp)
  mv t4, t0
  add s1, s0, t4
  lw t0, 100(sp)
  mv s0, t0
  add t4, s1, s0
  mv a0, t4

  addi sp, sp, 0
  li a7, 93
  ecall
