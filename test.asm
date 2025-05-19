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
  addi sp, sp, -272
mainEntry:
  la t2, g1
  lw t0, 0(t2)
  sw t0, 32(sp)
  lw t0, 32(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 36(sp)
  lw t0, 36(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 40(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 44(sp)
  lw t0, 44(sp)
  li t1, 4
  rem t0, t0, t1
  sw t0, 48(sp)
  lw t0, 40(sp)
  lw t1, 48(sp)
  add t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 56(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 60(sp)
  lw t0, 60(sp)
  li t1, 8
  sub t0, t0, t1
  sw t0, 64(sp)
  lw t0, 56(sp)
  lw t1, 64(sp)
  mul t0, t0, t1
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 72(sp)
  lw t0, 72(sp)
  li t1, 3
  div t0, t0, t1
  sw t0, 76(sp)
  lw t0, 76(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 80(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 84(sp)
  lw t0, 80(sp)
  lw t1, 84(sp)
  add t0, t0, t1
  sw t0, 88(sp)
  lw t0, 88(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 92(sp)
  lw t0, 92(sp)
  li t1, 4
  mul t0, t0, t1
  sw t0, 96(sp)
  lw t0, 96(sp)
  sw t0, 12(sp)
  lw t0, 12(sp)
  sw t0, 100(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t1, 15
  add t0, t0, t1
  sw t0, 108(sp)
  lw t0, 100(sp)
  lw t1, 108(sp)
  sub t0, t0, t1
  sw t0, 112(sp)
  lw t0, 112(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 116(sp)
  lw t0, 116(sp)
  sw t0, 0(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 120(sp)
  lw t0, 120(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 124(sp)
  lw t0, 124(sp)
  sw t0, 12(sp)
  lw t0, 0(sp)
  sw t0, 128(sp)
  lw t0, 128(sp)
  li t1, 6
  rem t0, t0, t1
  sw t0, 132(sp)
  lw t0, 132(sp)
  sw t0, 16(sp)
  lw t0, 12(sp)
  sw t0, 136(sp)
  lw t0, 16(sp)
  sw t0, 140(sp)
  lw t0, 136(sp)
  lw t1, 140(sp)
  mul t0, t0, t1
  sw t0, 144(sp)
  lw t0, 144(sp)
  sw t0, 16(sp)
  lw t0, 0(sp)
  sw t0, 148(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 152(sp)
  lw t0, 152(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 156(sp)
  lw t0, 148(sp)
  lw t1, 156(sp)
  rem t0, t0, t1
  sw t0, 160(sp)
  lw t0, 160(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 164(sp)
  lw t0, 164(sp)
  sw t0, 12(sp)
  lw t0, 12(sp)
  sw t0, 168(sp)
  lw t0, 16(sp)
  sw t0, 172(sp)
  lw t0, 168(sp)
  lw t1, 172(sp)
  add t0, t0, t1
  sw t0, 176(sp)
  lw t0, 176(sp)
  sw t0, 12(sp)
  lw t0, 12(sp)
  sw t0, 180(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 184(sp)
  lw t0, 184(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 188(sp)
  lw t0, 180(sp)
  lw t1, 188(sp)
  div t0, t0, t1
  sw t0, 192(sp)
  lw t0, 192(sp)
  sw t0, 24(sp)
  lw t0, 24(sp)
  sw t0, 196(sp)
  lw t0, 196(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 200(sp)
  lw t0, 200(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 204(sp)
  lw t0, 204(sp)
  sw t0, 28(sp)
  lw t0, 24(sp)
  sw t0, 208(sp)
  lw t0, 28(sp)
  sw t0, 212(sp)
  lw t0, 208(sp)
  lw t1, 212(sp)
  mul t0, t0, t1
  sw t0, 216(sp)
  lw t0, 216(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 220(sp)
  lw t0, 0(sp)
  sw t0, 224(sp)
  lw t0, 220(sp)
  lw t1, 224(sp)
  mul t0, t0, t1
  sw t0, 228(sp)
  lw t0, 228(sp)
  sw t0, 0(sp)
  lw t0, 8(sp)
  sw t0, 232(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 236(sp)
  lw t0, 236(sp)
  li t1, 5
  mul t0, t0, t1
  sw t0, 240(sp)
  lw t0, 232(sp)
  lw t1, 240(sp)
  add t0, t0, t1
  sw t0, 244(sp)
  lw t0, 244(sp)
  sw t0, 8(sp)
  lw t0, 0(sp)
  sw t0, 248(sp)
  lw t0, 8(sp)
  sw t0, 252(sp)
  lw t0, 248(sp)
  lw t1, 252(sp)
  sub t0, t0, t1
  sw t0, 256(sp)
  lw t0, 256(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 260(sp)
  lw a0, 260(sp)

done:
  addi sp, sp, 272
  li a7, 93
  ecall
