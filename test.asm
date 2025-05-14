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
  addi sp, sp, -176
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
  mv s1, t0
  li t1, 6
  rem a2, s1, t1
  la t2, gc2
  lw t0, 0(t2)
  mv s1, t0
  mul a3, a2, s1
  mv a2, a3
  mv a3, s0
  li t1, 8
  mul a4, a3, t1
  mv s1, a4
  mv a4, a2
  la t2, g3
  lw t0, 0(t2)
  mv a5, t0
  add a6, a4, a5
  li t1, 4
  div a4, a6, t1
  mv a3, a4
  mv a4, s1
  la t2, g4
  lw t0, 0(t2)
  mv a6, t0
  sub a5, a4, a6
  mv a4, a5
  mv a5, a4
  li t1, 128
  rem a7, a5, t1
  mv a5, s0
  add s2, a7, a5
  mv a6, s2
  la t2, gc2
  lw t0, 0(t2)
  mv a5, t0
  li t1, 3
  mul a7, a5, t1
  mv a5, a6
  li t1, 8
  div s3, a5, t1
  sub a5, a7, s3
  mv s2, a5
  mv s3, s2
  li t0, 0
  sub a7, t0, s3
  la t2, g1
  lw t0, 0(t2)
  mv s3, t0
  la t2, gc1
  lw t0, 0(t2)
  mv s4, t0
  add s5, s3, s4
  mul s3, a7, s5
  mv a5, s3
  mv a7, a5
  la t2, g2
  lw t0, 0(t2)
  mv s3, t0
  li t1, 2
  mul s4, s3, t1
  add s3, a7, s4
  mv s5, s3
  mv s3, s5
  li t1, 20
  rem s4, s3, t1
  li t1, 3
  mul s3, s4, t1
  mv s4, s3
  mv a7, s4
  li t1, 4
  mul s6, a7, t1
  li t1, 3
  add a7, s6, t1
  mv s3, a7
  la t2, g3
  lw t0, 0(t2)
  mv a7, t0
  li t1, 5
  mul s7, a7, t1
  mv a7, s3
  li t1, 7
  div s8, a7, t1
  sub a7, s7, s8
  mv s7, a4
  li t1, 10
  rem s8, s7, t1
  li t1, 2
  mul s7, s8, t1
  add s8, a7, s7
  mv s6, s8
  mv s8, s6
  la t2, gc1
  lw t0, 0(t2)
  mv s7, t0
  mul a7, s8, s7
  mv s8, a7
  mv a7, s8
  li t1, 2
  mul s9, a7, t1
  li t1, 31
  add a7, s9, t1
  mv s7, a7
  mv a7, s7
  li t1, 50
  rem s10, a7, t1
  la t2, gc3
  lw t0, 0(t2)
  mv a7, t0
  add s11, s10, a7
  li t1, 32
  rem s10, s11, t1
  li t1, 3
  mul a7, s10, t1
  mv s9, a7
  mv s10, s9
  li t1, 8
  mul s11, s10, t1
  li t1, 17
  sub s10, s11, t1
  mv a7, s10
  mv s10, a7
  li t1, 10
  div t3, s10, t1
  mv s10, a2
  li t1, 7
  rem t4, s10, t1
  add s10, t3, t4
  mv s11, s10
  mv s10, s11
  li t1, 4
  mul t4, s10, t1
  li t1, 97
  rem s10, t4, t1
  mv t4, s10
  mv t3, t4
  la t2, gc3
  lw t0, 0(t2)
  mv t5, t0
  mul t6, t3, t5
  la t2, g4
  lw t0, 0(t2)
  mv t3, t0
  li t1, 6
  rem t5, t3, t1
  li t1, 5
  mul t3, t5, t1
  add t5, t6, t3
  mv s10, t5
  mv t5, s10
  li t1, 256
  rem t3, t5, t1
  li t1, 1
  add t5, t3, t1
  mv t3, t5
  mv t6, t3
  li t1, 2
  mul a1, t6, t1
  li t1, 1
  add t6, a1, t1
  li t1, 3
  div a1, t6, t1
  sw a1, 8(sp)
  lw t0, 8(sp)
  mv a1, t0
  li t1, 50
  rem t6, a1, t1
  li t1, 3
  mul a1, t6, t1
  la t2, g1
  lw t0, 0(t2)
  mv t6, t0
  li t1, 16
  mul t5, t6, t1
  add t6, a1, t5
  sw t6, 4(sp)
  lw t0, 4(sp)
  mv t6, t0
  mv t5, a5
  add a1, t6, t5
  sw a1, 24(sp)
  lw t0, 24(sp)
  mv a1, t0
  li t1, 8
  mul t5, a1, t1
  li t1, 255
  sub a1, t5, t1
  sw a1, 12(sp)
  lw t0, 12(sp)
  mv a1, t0
  li t1, 100
  rem t5, a1, t1
  li t1, 5
  mul a1, t5, t1
  li t1, 26
  add t5, a1, t1
  sw t5, 16(sp)
  lw t0, 16(sp)
  mv t5, t0
  li t1, 5
  mul a1, t5, t1
  sw a1, 20(sp)
  lw t0, 20(sp)
  mv t5, t0
  la t2, g2
  lw t0, 0(t2)
  mv a1, t0
  li t1, 2
  mul t6, a1, t1
  sub a1, t5, t6
  sw a1, 44(sp)
  lw t0, 44(sp)
  mv a1, t0
  la t2, gc2
  lw t0, 0(t2)
  mv t6, t0
  li t1, 3
  rem t0, t6, t1
  sw t0, 32(sp)
  lw t0, 32(sp)
  li t1, 2
  add t0, t0, t1
  sw t0, 36(sp)
  lw t1, 36(sp)
  div t0, a1, t1
  sw t0, 40(sp)
  lw t0, 40(sp)
  sw t0, 28(sp)
  mv a1, s0
  mv t6, s5
  add t5, a1, t6
  mv a1, s10
  add t6, t5, a1
  li t1, 97
  rem t5, t6, t1
  mv a1, t5
  mv t5, a1
  li t1, 4
  mul t6, t5, t1
  li t1, 13
  rem t5, t6, t1
  li t0, 34
  add t6, t0, t5
  sw t6, 48(sp)
  lw t0, 28(sp)
  mv t5, t0
  li t1, 50
  rem t6, t5, t1
  li t1, 3
  mul t5, t6, t1
  mv t6, t5
  lw t0, 48(sp)
  mv t5, t0
  li t1, 7
  mul t0, t5, t1
  sw t0, 56(sp)
  sw t6, 60(sp)
  lw t0, 56(sp)
  lw t1, 60(sp)
  add t0, t0, t1
  sw t0, 64(sp)
  lw t0, 64(sp)
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  li t1, 256
  add t0, t0, t1
  sw t0, 72(sp)
  lw t0, 72(sp)
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 80(sp)
  lw t0, 80(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  li t1, 3
  add t0, t0, t1
  sw t0, 88(sp)
  lw t0, 88(sp)
  sw t0, 76(sp)
  lw t0, 76(sp)
  sw t0, 92(sp)
  lw t0, 92(sp)
  li t1, 1000
  rem t0, t0, t1
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 100(sp)
  lw t0, 100(sp)
  sw t0, 104(sp)
  la t2, gc1
  lw t0, 0(t2)
  sw t0, 108(sp)
  la t2, gc2
  lw t0, 0(t2)
  sw t0, 112(sp)
  lw t0, 108(sp)
  lw t1, 112(sp)
  add t0, t0, t1
  sw t0, 116(sp)
  la t2, gc3
  lw t0, 0(t2)
  sw t0, 120(sp)
  lw t0, 116(sp)
  lw t1, 120(sp)
  add t0, t0, t1
  sw t0, 124(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 128(sp)
  lw t0, 124(sp)
  lw t1, 128(sp)
  add t0, t0, t1
  sw t0, 132(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 136(sp)
  lw t0, 132(sp)
  lw t1, 136(sp)
  add t0, t0, t1
  sw t0, 140(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 144(sp)
  lw t0, 140(sp)
  lw t1, 144(sp)
  add t0, t0, t1
  sw t0, 148(sp)
  la t2, g4
  lw t0, 0(t2)
  sw t0, 152(sp)
  lw t0, 148(sp)
  lw t1, 152(sp)
  add t0, t0, t1
  sw t0, 156(sp)
  sw s0, 160(sp)
  lw t0, 156(sp)
  lw t1, 160(sp)
  add s0, t0, t1
  mv t5, a2
  add a2, s0, t5
  mv s0, s1
  add t5, a2, s0
  mv s0, a3
  add a2, t5, s0
  mv s0, a4
  add t5, a2, s0
  mv s0, a6
  add a2, t5, s0
  mv s0, s2
  add t5, a2, s0
  mv s0, a5
  add a2, t5, s0
  mv s0, s5
  add t5, a2, s0
  mv s0, s4
  add a2, t5, s0
  mv s0, s3
  add t5, a2, s0
  mv s0, s6
  add a2, t5, s0
  mv s0, s8
  add t5, a2, s0
  mv s0, s7
  add a2, t5, s0
  mv s0, s9
  add t5, a2, s0
  mv s0, a7
  add a2, t5, s0
  mv s0, s11
  add t5, a2, s0
  mv s0, t4
  add a2, t5, s0
  mv s0, s10
  add t5, a2, s0
  mv s0, t3
  add a2, t5, s0
  lw t0, 8(sp)
  mv s0, t0
  add t5, a2, s0
  lw t0, 4(sp)
  mv a2, t0
  add s0, t5, a2
  lw t0, 24(sp)
  mv t5, t0
  add a2, s0, t5
  lw t0, 12(sp)
  mv s0, t0
  add t5, a2, s0
  lw t0, 16(sp)
  mv a2, t0
  add s0, t5, a2
  lw t0, 20(sp)
  mv t5, t0
  add a2, s0, t5
  lw t0, 44(sp)
  mv s0, t0
  add t5, a2, s0
  lw t0, 28(sp)
  mv a2, t0
  add s0, t5, a2
  mv t5, a1
  add a2, s0, t5
  lw t0, 48(sp)
  mv t5, t0
  add s0, a2, t5
  mv a2, t6
  add t5, s0, a2
  lw t0, 52(sp)
  mv a2, t0
  add s0, t5, a2
  lw t0, 76(sp)
  mv t5, t0
  add a2, s0, t5
  lw t0, 104(sp)
  mv s0, t0
  add t5, a2, s0
  mv a0, t5
  addi sp, sp, 0
  li a7, 93
  ecall
