  .text
  .globl main
main:
  addi sp, sp, -352
mainEntry:
  li t0, 1
  mv a3, t0
  li t0, 2
  mv a4, t0
  li t0, 3
  mv a5, t0
  li t0, 4
  mv a6, t0
  li t0, 5
  sw t0, 0(sp)
  li t0, 6
  sw t0, 4(sp)
  li t0, 7
  sw t0, 8(sp)
  li t0, 8
  sw t0, 12(sp)
  li t0, 9
  sw t0, 16(sp)
  li t0, 10
  sw t0, 20(sp)
  li t0, 11
  sw t0, 24(sp)
  li t0, 12
  sw t0, 28(sp)
  li t0, 13
  sw t0, 32(sp)
  li t0, 14
  sw t0, 36(sp)
  li t0, 15
  sw t0, 40(sp)
  li t0, 16
  sw t0, 44(sp)
  li t0, 17
  sw t0, 48(sp)
  li t0, 18
  sw t0, 52(sp)
  li t0, 19
  sw t0, 56(sp)
  li t0, 20
  sw t0, 60(sp)
  li t0, 21
  sw t0, 64(sp)
  li t0, 22
  sw t0, 68(sp)
  li t0, 23
  sw t0, 72(sp)
  li t0, 24
  sw t0, 76(sp)
  li t0, 25
  sw t0, 80(sp)
  li t0, 26
  sw t0, 84(sp)
  li t0, 0
  sw t0, 92(sp)
  j s7

while.cond:
  lw t0, 92(sp)
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 8
  blt t0, t1, s2
  j s1

while.body:
  sw a3, 104(sp)
  sw a4, 108(sp)
  lw t0, 104(sp)
  lw t1, 108(sp)
  mul t0, t0, t1
  sw t0, 112(sp)
  sw a5, 116(sp)
  sw a6, 120(sp)
  lw t0, 116(sp)
  lw t1, 120(sp)
  rem t0, t0, t1
  sw t0, 124(sp)
  lw t0, 112(sp)
  lw t1, 124(sp)
  add t0, t0, t1
  sw t0, 128(sp)
  lw t0, 0(sp)
  sw t0, 132(sp)
  lw t0, 4(sp)
  sw t0, 136(sp)
  lw t0, 132(sp)
  lw t1, 136(sp)
  div t0, t0, t1
  sw t0, 140(sp)
  lw t0, 128(sp)
  lw t1, 140(sp)
  sub t0, t0, t1
  sw t0, 144(sp)
  lw t0, 144(sp)
  sw t0, 88(sp)
  lw t0, 88(sp)
  sw t0, 148(sp)
  lw t0, 148(sp)
  li t1, 50
  bgt t0, t1, s6
  j s10

if.then:
  lw t0, 88(sp)
  sw t0, 156(sp)
  lw t0, 8(sp)
  sw t0, 160(sp)
  lw t0, 12(sp)
  sw t0, 164(sp)
  lw t0, 160(sp)
  lw t1, 164(sp)
  add t0, t0, t1
  sw t0, 168(sp)
  lw t0, 156(sp)
  lw t1, 168(sp)
  mul t0, t0, t1
  sw t0, 172(sp)
  lw t0, 16(sp)
  sw t0, 176(sp)
  lw t0, 172(sp)
  lw t1, 176(sp)
  div t0, t0, t1
  sw t0, 180(sp)
  lw t0, 180(sp)
  sw t0, 88(sp)
  lw t0, 88(sp)
  sw t0, 184(sp)
  lw t0, 184(sp)
  li t1, 100
  blt t0, t1, s11
  j s4

if.then18:
  lw t0, 20(sp)
  sw t0, 192(sp)
  lw t0, 24(sp)
  sw t0, 196(sp)
  lw t0, 28(sp)
  sw t0, 200(sp)
  lw t0, 196(sp)
  lw t1, 200(sp)
  mul t0, t0, t1
  sw t0, 204(sp)
  lw t0, 32(sp)
  sw t0, 208(sp)
  lw t0, 204(sp)
  lw t1, 208(sp)
  rem t0, t0, t1
  sw t0, 212(sp)
  lw t0, 192(sp)
  lw t1, 212(sp)
  add t0, t0, t1
  sw t0, 216(sp)
  lw t0, 216(sp)
  sw t0, 20(sp)
  j s0

if.else:
  lw t0, 36(sp)
  sw t0, 220(sp)
  lw t0, 40(sp)
  sw t0, 224(sp)
  lw t0, 44(sp)
  sw t0, 228(sp)
  lw t0, 224(sp)
  lw t1, 228(sp)
  mul t0, t0, t1
  sw t0, 232(sp)
  lw t0, 48(sp)
  sw t0, 236(sp)
  lw t0, 232(sp)
  lw t1, 236(sp)
  div t0, t0, t1
  sw t0, 240(sp)
  lw t0, 220(sp)
  lw t1, 240(sp)
  sub t0, t0, t1
  sw t0, 244(sp)
  lw t0, 244(sp)
  sw t0, 36(sp)
  lw t0, 36(sp)
  sw t0, 248(sp)
  lw t0, 248(sp)
  li t1, 0
  blt t0, t1, t3
  j s9

if.then35:
  j s1

if.else36:
  j s5

if.end:
  j s0

if.end37:
  j a2

if.else38:
  lw t0, 52(sp)
  sw t0, 256(sp)
  lw t0, 56(sp)
  sw t0, 260(sp)
  lw t0, 60(sp)
  sw t0, 264(sp)
  lw t0, 260(sp)
  lw t1, 264(sp)
  sub t0, t0, t1
  sw t0, 268(sp)
  lw t0, 64(sp)
  sw t0, 272(sp)
  lw t0, 268(sp)
  lw t1, 272(sp)
  mul t0, t0, t1
  sw t0, 276(sp)
  lw t0, 256(sp)
  lw t1, 276(sp)
  add t0, t0, t1
  sw t0, 280(sp)
  lw t0, 280(sp)
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 284(sp)
  lw t0, 284(sp)
  li t1, 200
  bgt t0, t1, s3
  j s8

if.then48:
  j s7

if.else49:
  j a1

if.end50:
  j a2

if.end51:
  lw t0, 72(sp)
  sw t0, 292(sp)
  lw t0, 76(sp)
  sw t0, 296(sp)
  lw t0, 292(sp)
  lw t1, 296(sp)
  mul t0, t0, t1
  sw t0, 300(sp)
  lw t0, 80(sp)
  sw t0, 304(sp)
  lw t0, 300(sp)
  lw t1, 304(sp)
  rem t0, t0, t1
  sw t0, 308(sp)
  lw t0, 84(sp)
  sw t0, 312(sp)
  lw t0, 308(sp)
  lw t1, 312(sp)
  add t0, t0, t1
  sw t0, 316(sp)
  lw t0, 316(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 320(sp)
  lw t0, 320(sp)
  li t1, 2
  div t0, t0, t1
  sw t0, 324(sp)
  lw t0, 92(sp)
  sw t0, 328(sp)
  lw t0, 328(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 332(sp)
  lw t0, 324(sp)
  lw t1, 332(sp)
  mul t0, t0, t1
  sw t0, 336(sp)
  lw t0, 336(sp)
  sw t0, 84(sp)
  lw t0, 92(sp)
  sw t0, 340(sp)
  lw t0, 340(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 344(sp)
  lw t0, 344(sp)
  sw t0, 92(sp)
  j s7

while.end:
  lw t0, 88(sp)
  mv a6, t0
  lw t0, 84(sp)
  mv a5, t0
  add a4, a6, a5
  mv a0, a4

  addi sp, sp, 352
  li a7, 93
  ecall
