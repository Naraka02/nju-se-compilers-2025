  .text
  .globl main
main:
  addi sp, sp, -272
mainEntry:
  li t0, 1
  sw t0, 108(sp)
  li t0, 2
  sw t0, 0(sp)
  li t0, 3
  sw t0, 4(sp)
  li t0, 4
  sw t0, 8(sp)
  li t0, 5
  sw t0, 12(sp)
  li t0, 6
  sw t0, 16(sp)
  li t0, 7
  sw t0, 20(sp)
  li t0, 8
  sw t0, 24(sp)
  li t0, 9
  sw t0, 28(sp)
  li t0, 10
  sw t0, 32(sp)
  li t0, 11
  sw t0, 36(sp)
  li t0, 12
  sw t0, 40(sp)
  li t0, 13
  sw t0, 44(sp)
  li t0, 14
  sw t0, 48(sp)
  li t0, 15
  sw t0, 52(sp)
  li t0, 16
  sw t0, 56(sp)
  li t0, 17
  sw t0, 60(sp)
  li t0, 18
  sw t0, 64(sp)
  li t0, 19
  sw t0, 68(sp)
  li t0, 20
  sw t0, 72(sp)
  li t0, 21
  sw t0, 76(sp)
  li t0, 22
  sw t0, 80(sp)
  li t0, 23
  sw t0, 84(sp)
  li t0, 24
  sw t0, 88(sp)
  li t0, 25
  sw t0, 92(sp)
  li t0, 26
  sw t0, 96(sp)
  li t0, 0
  sw t0, 104(sp)
  j while.cond

while.cond:
  lw t0, 104(sp)
  mv t3, t0
  li t1, 8
  blt t3, t1, while.body
  j while.end

while.body:
  lw t0, 108(sp)
  mv t3, t0
  lw t0, 0(sp)
  sw t0, 116(sp)
  lw t1, 116(sp)
  mul t0, t3, t1
  sw t0, 120(sp)
  lw t0, 4(sp)
  mv t3, t0
  lw t0, 8(sp)
  sw t0, 124(sp)
  lw t1, 124(sp)
  rem t0, t3, t1
  sw t0, 128(sp)
  lw t0, 120(sp)
  lw t1, 128(sp)
  add t0, t0, t1
  sw t0, 132(sp)
  lw t0, 12(sp)
  mv t3, t0
  lw t0, 16(sp)
  sw t0, 136(sp)
  lw t1, 136(sp)
  div t0, t3, t1
  sw t0, 140(sp)
  lw t0, 132(sp)
  lw t1, 140(sp)
  sub t3, t0, t1
  sw t3, 100(sp)
  lw t0, 100(sp)
  mv t3, t0
  li t1, 50
  bgt t3, t1, if.then
  j if.else38

if.then:
  lw t0, 100(sp)
  sw t0, 148(sp)
  lw t0, 20(sp)
  mv t3, t0
  lw t0, 24(sp)
  sw t0, 152(sp)
  lw t1, 152(sp)
  add t0, t3, t1
  sw t0, 156(sp)
  lw t0, 148(sp)
  lw t1, 156(sp)
  mul t3, t0, t1
  lw t0, 28(sp)
  sw t0, 160(sp)
  lw t1, 160(sp)
  div t0, t3, t1
  sw t0, 164(sp)
  lw t0, 164(sp)
  sw t0, 100(sp)
  lw t0, 100(sp)
  mv t3, t0
  li t1, 100
  blt t3, t1, if.then18
  j if.else

if.then18:
  lw t0, 32(sp)
  sw t0, 172(sp)
  lw t0, 36(sp)
  mv t3, t0
  lw t0, 40(sp)
  sw t0, 176(sp)
  lw t1, 176(sp)
  mul t0, t3, t1
  sw t0, 180(sp)
  lw t0, 44(sp)
  mv t3, t0
  lw t0, 180(sp)
  rem t0, t0, t3
  sw t0, 184(sp)
  lw t0, 172(sp)
  lw t1, 184(sp)
  add t3, t0, t1
  sw t3, 32(sp)
  j if.end37

if.else:
  lw t0, 48(sp)
  sw t0, 188(sp)
  lw t0, 52(sp)
  mv t3, t0
  lw t0, 56(sp)
  sw t0, 192(sp)
  lw t1, 192(sp)
  mul t0, t3, t1
  sw t0, 196(sp)
  lw t0, 60(sp)
  mv t3, t0
  lw t0, 196(sp)
  div t0, t0, t3
  sw t0, 200(sp)
  lw t0, 188(sp)
  lw t1, 200(sp)
  sub t3, t0, t1
  sw t3, 48(sp)
  lw t0, 48(sp)
  mv t3, t0
  li t1, 0
  blt t3, t1, if.then35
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
  lw t0, 64(sp)
  sw t0, 208(sp)
  lw t0, 68(sp)
  mv t3, t0
  lw t0, 72(sp)
  sw t0, 212(sp)
  lw t1, 212(sp)
  sub t0, t3, t1
  sw t0, 216(sp)
  lw t0, 76(sp)
  mv t3, t0
  lw t0, 216(sp)
  mul t0, t0, t3
  sw t0, 220(sp)
  lw t0, 208(sp)
  lw t1, 220(sp)
  add t3, t0, t1
  sw t3, 64(sp)
  lw t0, 64(sp)
  mv t3, t0
  li t1, 200
  bgt t3, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 84(sp)
  mv t3, t0
  lw t0, 88(sp)
  sw t0, 228(sp)
  lw t1, 228(sp)
  mul t0, t3, t1
  sw t0, 232(sp)
  lw t0, 92(sp)
  mv t3, t0
  lw t0, 232(sp)
  rem t0, t0, t3
  sw t0, 236(sp)
  lw t0, 96(sp)
  mv t3, t0
  lw t0, 236(sp)
  add t0, t0, t3
  sw t0, 240(sp)
  lw t0, 240(sp)
  sw t0, 80(sp)
  lw t0, 80(sp)
  mv t3, t0
  li t1, 2
  div t0, t3, t1
  sw t0, 244(sp)
  lw t0, 104(sp)
  mv t3, t0
  li t1, 3
  rem t0, t3, t1
  sw t0, 248(sp)
  lw t0, 244(sp)
  lw t1, 248(sp)
  mul t3, t0, t1
  sw t3, 96(sp)
  lw t0, 104(sp)
  mv t3, t0
  li t1, 1
  add t0, t3, t1
  sw t0, 252(sp)
  lw t0, 252(sp)
  sw t0, 104(sp)
  j while.cond

while.end:
  lw t0, 100(sp)
  mv t3, t0
  lw t0, 96(sp)
  sw t0, 256(sp)
  lw t1, 256(sp)
  add t0, t3, t1
  sw t0, 260(sp)
  lw a0, 260(sp)

  addi sp, sp, 0
  li a7, 93
  ecall
