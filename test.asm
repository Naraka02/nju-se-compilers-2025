  .text
  .globl main
main:
  addi sp, sp, -304
mainEntry:
  li t0, 1
  sw t0, 0(sp)
  li t0, 2
  sw t0, 8(sp)
  li t0, 3
  sw t0, 12(sp)
  li t0, 4
  sw t0, 16(sp)
  li t0, 5
  sw t0, 20(sp)
  li t0, 6
  sw t0, 24(sp)
  li t0, 7
  sw t0, 28(sp)
  li t0, 8
  sw t0, 36(sp)
  li t0, 9
  sw t0, 40(sp)
  li t0, 10
  sw t0, 44(sp)
  li t0, 11
  sw t0, 48(sp)
  li t0, 12
  sw t0, 56(sp)
  li t0, 13
  sw t0, 60(sp)
  li t0, 14
  sw t0, 68(sp)
  li t0, 15
  sw t0, 76(sp)
  li t0, 16
  sw t0, 80(sp)
  li t0, 17
  sw t0, 84(sp)
  li t0, 18
  sw t0, 88(sp)
  li t0, 19
  sw t0, 96(sp)
  li t0, 20
  sw t0, 100(sp)
  li t0, 21
  sw t0, 104(sp)
  li t0, 22
  sw t0, 108(sp)
  li t0, 23
  sw t0, 116(sp)
  li t0, 24
  sw t0, 120(sp)
  li t0, 25
  sw t0, 124(sp)
  li t0, 26
  sw t0, 128(sp)
  li t0, 0
  sw t0, 220(sp)
  j while.cond

while.cond:
  lw t0, 220(sp)
  mv s2, t0
  li t1, 8
  blt s2, t1, while.body
  j while.end

while.body:
  lw t0, 0(sp)
  sw t0, 184(sp)
  lw t0, 8(sp)
  sw t0, 196(sp)
  lw t0, 184(sp)
  lw t1, 196(sp)
  mul t0, t0, t1
  sw t0, 244(sp)
  lw t0, 12(sp)
  sw t0, 192(sp)
  lw t0, 16(sp)
  sw t0, 168(sp)
  lw t0, 192(sp)
  lw t1, 168(sp)
  rem t0, t0, t1
  sw t0, 176(sp)
  lw t0, 244(sp)
  lw t1, 176(sp)
  add t0, t0, t1
  sw t0, 200(sp)
  lw t0, 20(sp)
  sw t0, 164(sp)
  lw t0, 24(sp)
  sw t0, 180(sp)
  lw t0, 164(sp)
  lw t1, 180(sp)
  div t0, t0, t1
  sw t0, 160(sp)
  lw t0, 200(sp)
  lw t1, 160(sp)
  sub s9, t0, t1
  sw s9, 296(sp)
  lw t0, 296(sp)
  sw t0, 172(sp)
  lw t0, 172(sp)
  li t1, 50
  bgt t0, t1, if.then
  j if.else38

if.then:
  lw t0, 296(sp)
  sw t0, 152(sp)
  lw t0, 28(sp)
  sw t0, 4(sp)
  lw t0, 36(sp)
  sw t0, 72(sp)
  lw t0, 4(sp)
  lw t1, 72(sp)
  add t3, t0, t1
  lw t0, 152(sp)
  mul t0, t0, t3
  sw t0, 268(sp)
  lw t0, 40(sp)
  sw t0, 64(sp)
  lw t0, 268(sp)
  lw t1, 64(sp)
  div t0, t0, t1
  sw t0, 252(sp)
  lw t0, 252(sp)
  sw t0, 296(sp)
  lw t0, 296(sp)
  sw t0, 52(sp)
  lw t0, 52(sp)
  li t1, 100
  blt t0, t1, if.then18
  j if.else

if.then18:
  lw t0, 44(sp)
  sw t0, 112(sp)
  lw t0, 48(sp)
  mv s8, t0
  lw t0, 56(sp)
  mv s10, t0
  mul s5, s8, s10
  lw t0, 60(sp)
  mv a5, t0
  rem s4, s5, a5
  lw t0, 112(sp)
  add s3, t0, s4
  sw s3, 44(sp)
  j if.end37

if.else:
  lw t0, 68(sp)
  mv a3, t0
  lw t0, 76(sp)
  mv a4, t0
  lw t0, 80(sp)
  mv a1, t0
  mul s7, a4, a1
  lw t0, 84(sp)
  sw t0, 208(sp)
  lw t1, 208(sp)
  div s1, s7, t1
  sub s0, a3, s1
  sw s0, 68(sp)
  lw t0, 68(sp)
  sw t0, 228(sp)
  lw t0, 228(sp)
  li t1, 0
  blt t0, t1, if.then35
  j if.else36

if.then35:
  j while.end

if.else36:
  j if.end

if.end:
  j if.end37

if.end37:
  j if.end51

if.else38:
  lw t0, 88(sp)
  sw t0, 224(sp)
  lw t0, 96(sp)
  sw t0, 144(sp)
  lw t0, 100(sp)
  sw t0, 148(sp)
  lw t0, 144(sp)
  lw t1, 148(sp)
  sub s6, t0, t1
  lw t0, 104(sp)
  sw t0, 132(sp)
  lw t1, 132(sp)
  mul t0, s6, t1
  sw t0, 92(sp)
  lw t0, 224(sp)
  lw t1, 92(sp)
  add t0, t0, t1
  sw t0, 32(sp)
  lw t0, 32(sp)
  sw t0, 88(sp)
  lw t0, 88(sp)
  sw t0, 156(sp)
  lw t0, 156(sp)
  li t1, 200
  bgt t0, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 116(sp)
  sw t0, 276(sp)
  lw t0, 120(sp)
  sw t0, 272(sp)
  lw t0, 276(sp)
  lw t1, 272(sp)
  mul a6, t0, t1
  lw t0, 124(sp)
  sw t0, 288(sp)
  lw t1, 288(sp)
  rem t0, a6, t1
  sw t0, 256(sp)
  lw t0, 128(sp)
  sw t0, 284(sp)
  lw t0, 256(sp)
  lw t1, 284(sp)
  add t0, t0, t1
  sw t0, 140(sp)
  lw t0, 140(sp)
  sw t0, 108(sp)
  lw t0, 108(sp)
  sw t0, 280(sp)
  lw t0, 280(sp)
  li t1, 2
  div t0, t0, t1
  sw t0, 236(sp)
  lw t0, 220(sp)
  sw t0, 248(sp)
  lw t0, 248(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 204(sp)
  lw t0, 236(sp)
  lw t1, 204(sp)
  mul t0, t0, t1
  sw t0, 232(sp)
  lw t0, 232(sp)
  sw t0, 128(sp)
  lw t0, 220(sp)
  sw t0, 240(sp)
  lw t0, 240(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 212(sp)
  lw t0, 212(sp)
  sw t0, 220(sp)
  j while.cond

while.end:
  lw t0, 296(sp)
  sw t0, 260(sp)
  lw t0, 128(sp)
  sw t0, 264(sp)
  lw t0, 260(sp)
  lw t1, 264(sp)
  add t0, t0, t1
  sw t0, 216(sp)
  lw a0, 216(sp)

  addi sp, sp, 304
  li a7, 93
  ecall
