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
  addi sp, sp, -208
mainEntry:
  la t2, g1
  lw t0, 0(t2)
  sw t0, 4(sp)
  lw t0, 4(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 12(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 16(sp)
  lw t0, 16(sp)
  li t1, 4
  rem t0, t0, t1
  sw t0, 20(sp)
  lw t0, 12(sp)
  lw t1, 20(sp)
  add t0, t0, t1
  sw t0, 24(sp)
  lw t0, 24(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 28(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 32(sp)
  lw t0, 32(sp)
  li t1, 8
  sub t0, t0, t1
  sw t0, 36(sp)
  lw t0, 28(sp)
  lw t1, 36(sp)
  mul t0, t0, t1
  sw t0, 40(sp)
  lw t0, 40(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 44(sp)
  lw t0, 44(sp)
  li t1, 3
  div t0, t0, t1
  sw t0, 48(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 52(sp)
  lw t0, 48(sp)
  lw t1, 52(sp)
  add t0, t0, t1
  sw t0, 56(sp)
  lw t0, 56(sp)
  sw t0, 60(sp)
  lw t0, 60(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  li t1, 4
  mul t0, t0, t1
  sw t0, 72(sp)
  lw t0, 72(sp)
  sw t0, 64(sp)
  lw t0, 64(sp)
  sw t0, 76(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 80(sp)
  lw t0, 80(sp)
  li t1, 15
  add t0, t0, t1
  sw t0, 84(sp)
  lw t0, 76(sp)
  lw t1, 84(sp)
  sub t0, t0, t1
  sw t0, 88(sp)
  lw t0, 88(sp)
  sw t0, 64(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 100(sp)
  lw t0, 64(sp)
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t1, 6
  rem t0, t0, t1
  sw t0, 108(sp)
  lw t0, 100(sp)
  lw t1, 108(sp)
  mul t0, t0, t1
  sw t0, 112(sp)
  lw t0, 112(sp)
  sw t0, 92(sp)
  lw t0, 92(sp)
  sw t0, 116(sp)
  lw t0, 60(sp)
  sw t0, 120(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 124(sp)
  lw t0, 124(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 128(sp)
  lw t0, 120(sp)
  lw t1, 128(sp)
  rem t0, t0, t1
  sw t0, 132(sp)
  lw t0, 132(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 136(sp)
  lw t0, 116(sp)
  lw t1, 136(sp)
  add t0, t0, t1
  sw t0, 140(sp)
  lw t0, 140(sp)
  sw t0, 92(sp)
  lw t0, 92(sp)
  sw t0, 144(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 148(sp)
  lw t0, 148(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 152(sp)
  lw t0, 144(sp)
  lw t1, 152(sp)
  div t0, t0, t1
  sw t0, 156(sp)
  lw t0, 156(sp)
  sw t0, 92(sp)
  lw t0, 0(sp)
  sw t0, 160(sp)
  lw t0, 92(sp)
  sw t0, 164(sp)
  lw t0, 164(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 168(sp)
  lw t0, 168(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 172(sp)
  lw t0, 160(sp)
  lw t1, 172(sp)
  mul t0, t0, t1
  sw t0, 176(sp)
  lw t0, 64(sp)
  sw t0, 180(sp)
  lw t0, 176(sp)
  lw t1, 180(sp)
  mul t0, t0, t1
  sw t0, 184(sp)
  lw t0, 60(sp)
  sw t0, 188(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 192(sp)
  lw t0, 192(sp)
  li t1, 5
  mul t0, t0, t1
  sw t0, 196(sp)
  lw t0, 188(sp)
  lw t1, 196(sp)
  add t0, t0, t1
  sw t0, 200(sp)
  lw t0, 184(sp)
  lw t1, 200(sp)
  sub t0, t0, t1
  sw t0, 204(sp)
  lw a0, 204(sp)

done:
  addi sp, sp, 208
  li a7, 93
  ecall
