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
  lw s1, 0(t2)
  li t1, 3
  mul a1, s1, t1
  la t2, g1
  lw s1, 0(t2)
  add a2, a1, s1
  mv s0, a2
  la t2, g2
  lw s1, 0(t2)
  li t1, 6
  rem a2, s1, t1
  la t2, gc2
  lw s1, 0(t2)
  mul a3, a2, s1
  mv a2, a3
  mv a3, s0
  li t1, 8
  mul a4, a3, t1
  mv s1, a4
  mv a4, a2
  la t2, g3
  lw a5, 0(t2)
  add a6, a4, a5
  li t1, 4
  div a4, a6, t1
  mv a3, a4
  mv a4, s1
  la t2, g4
  lw a6, 0(t2)
  sub a5, a4, a6
  mv a4, a5
  mv a5, a4
  li t1, 128
  rem a7, a5, t1
  mv a5, s0
  add s2, a7, a5
  mv a6, s2
  la t2, gc2
  lw a5, 0(t2)
  li t1, 3
  mul a7, a5, t1
  mv a5, a6
  li t1, 8
  div s3, a5, t1
  sub a5, a7, s3
  mv s2, a5
  mv s3, s2
  li t1, 0
  sub a7, s3, t1
  la t2, g1
  lw s3, 0(t2)
  la t2, gc1
  lw s4, 0(t2)
  add s5, s3, s4
  mul s3, a7, s5
  mv a5, s3
  mv a7, a5
  la t2, g2
  lw s3, 0(t2)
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
  lw a7, 0(t2)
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
  lw s7, 0(t2)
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
  lw a7, 0(t2)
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
  lw t5, 0(t2)
  mul t6, t3, t5
  la t2, g4
  lw t3, 0(t2)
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
  la t2, 8(sp)
  sw a1, 0(t2)
  la t2, 8(sp)
  lw a1, 0(t2)
  li t1, 50
  rem t6, a1, t1
  li t1, 3
  mul a1, t6, t1
  la t2, g1
  lw t6, 0(t2)
  li t1, 16
  mul t5, t6, t1
  add t6, a1, t5
  la t2, 4(sp)
  sw t6, 0(t2)
  la t2, 4(sp)
  lw t6, 0(t2)
  mv t5, a5
  add a1, t6, t5
  la t2, 24(sp)
  sw a1, 0(t2)
  la t2, 24(sp)
  lw a1, 0(t2)
  li t1, 8
  mul t5, a1, t1
  li t1, 255
  sub a1, t5, t1
  la t2, 12(sp)
  sw a1, 0(t2)
  la t2, 12(sp)
  lw a1, 0(t2)
  li t1, 100
  rem t5, a1, t1
  li t1, 5
  mul a1, t5, t1
  li t1, 26
  add t5, a1, t1
  la t2, 16(sp)
  sw t5, 0(t2)
  la t2, 16(sp)
  lw t5, 0(t2)
  li t1, 5
  mul a1, t5, t1
  la t2, 20(sp)
  sw a1, 0(t2)
  la t2, 20(sp)
  lw t5, 0(t2)
  la t2, g2
  lw a1, 0(t2)
  li t1, 2
  mul t6, a1, t1
  sub a1, t5, t6
  la t2, 44(sp)
  sw a1, 0(t2)
  la t2, 44(sp)
  lw a1, 0(t2)
  la t2, gc2
  lw t6, 0(t2)
  li t1, 3
  rem 32(sp), t6, t1
  li t1, 2
  add 36(sp), 32(sp), t1
  div 40(sp), a1, 36(sp)
  la t2, 40(sp)
  lw t0, 0(t2)
  la t2, 28(sp)
  sw t0, 0(t2)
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
  li t1, 34
  add t6, t5, t1
  la t2, 48(sp)
  sw t6, 0(t2)
  la t2, 28(sp)
  lw t5, 0(t2)
  li t1, 50
  rem t6, t5, t1
  li t1, 3
  mul t5, t6, t1
  mv t6, t5
  la t2, 48(sp)
  lw t5, 0(t2)
  li t1, 7
  mul 56(sp), t5, t1
  la t2, 60(sp)
  lw t6, 0(t2)
  add 64(sp), 56(sp), 60(sp)
  la t2, 64(sp)
  lw t0, 0(t2)
  la t2, 52(sp)
  sw t0, 0(t2)
  la t2, 52(sp)
  lw t0, 0(t2)
  la t2, 68(sp)
  sw t0, 0(t2)
  li t1, 256
  add 72(sp), 68(sp), t1
  la t2, 72(sp)
  lw t0, 0(t2)
  la t2, 52(sp)
  sw t0, 0(t2)
  la t2, 52(sp)
  lw t0, 0(t2)
  la t2, 80(sp)
  sw t0, 0(t2)
  li t1, 2
  mul 84(sp), 80(sp), t1
  li t1, 3
  add 88(sp), 84(sp), t1
  la t2, 88(sp)
  lw t0, 0(t2)
  la t2, 76(sp)
  sw t0, 0(t2)
  la t2, 76(sp)
  lw t0, 0(t2)
  la t2, 92(sp)
  sw t0, 0(t2)
  li t1, 1000
  rem 96(sp), 92(sp), t1
  li t1, 2
  mul 100(sp), 96(sp), t1
  la t2, 100(sp)
  lw t0, 0(t2)
  la t2, 104(sp)
  sw t0, 0(t2)
  la t2, gc1
  lw t0, 0(t2)
  la t2, 108(sp)
  sw t0, 0(t2)
  la t2, gc2
  lw t0, 0(t2)
  la t2, 112(sp)
  sw t0, 0(t2)
  add 116(sp), 108(sp), 112(sp)
  la t2, gc3
  lw t0, 0(t2)
  la t2, 120(sp)
  sw t0, 0(t2)
  add 124(sp), 116(sp), 120(sp)
  la t2, g1
  lw t0, 0(t2)
  la t2, 128(sp)
  sw t0, 0(t2)
  add 132(sp), 124(sp), 128(sp)
  la t2, g2
  lw t0, 0(t2)
  la t2, 136(sp)
  sw t0, 0(t2)
  add 140(sp), 132(sp), 136(sp)
  la t2, g3
  lw t0, 0(t2)
  la t2, 144(sp)
  sw t0, 0(t2)
  add 148(sp), 140(sp), 144(sp)
  la t2, g4
  lw t0, 0(t2)
  la t2, 152(sp)
  sw t0, 0(t2)
  add 156(sp), 148(sp), 152(sp)
  la t2, 160(sp)
  lw s0, 0(t2)
  add s0, 156(sp), 160(sp)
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
  la t2, 8(sp)
  lw s0, 0(t2)
  add t5, a2, s0
  la t2, 4(sp)
  lw a2, 0(t2)
  add s0, t5, a2
  la t2, 24(sp)
  lw t5, 0(t2)
  add a2, s0, t5
  la t2, 12(sp)
  lw s0, 0(t2)
  add t5, a2, s0
  la t2, 16(sp)
  lw a2, 0(t2)
  add s0, t5, a2
  la t2, 20(sp)
  lw t5, 0(t2)
  add a2, s0, t5
  la t2, 44(sp)
  lw s0, 0(t2)
  add t5, a2, s0
  la t2, 28(sp)
  lw a2, 0(t2)
  add s0, t5, a2
  mv t5, a1
  add a2, s0, t5
  la t2, 48(sp)
  lw t5, 0(t2)
  add s0, a2, t5
  mv a2, t6
  add t5, s0, a2
  la t2, 52(sp)
  lw a2, 0(t2)
  add s0, t5, a2
  la t2, 76(sp)
  lw t5, 0(t2)
  add a2, s0, t5
  la t2, 104(sp)
  lw s0, 0(t2)
  add t5, a2, s0
  mv a0, t5
  addi sp, sp, 0
  li a7, 93
  ecall
