  .text
  .globl main
main:
  addi sp, sp, -288
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv s0, t0
  li t0, 3
  mv s1, t0
  li t0, 4
  mv s2, t0
  li t0, 5
  mv s3, t0
  li t0, 6
  mv s4, t0
  li t0, 7
  mv s5, t0
  li t0, 8
  mv s6, t0
  li t0, 9
  mv s7, t0
  li t0, 10
  mv s8, t0
  li t0, 11
  mv s9, t0
  li t0, 12
  mv s10, t0
  li t0, 13
  mv s11, t0
  li t0, 14
  mv a1, t0
  li t0, 15
  mv a2, t0
  li t0, 16
  mv a3, t0
  li t0, 17
  mv a4, t0
  li t0, 18
  mv a5, t0
  li t0, 19
  mv a6, t0
  li t0, 20
  sw t0, 0(sp)
  li t0, 21
  sw t0, 4(sp)
  li t0, 22
  sw t0, 8(sp)
  li t0, 23
  sw t0, 12(sp)
  li t0, 24
  sw t0, 16(sp)
  li t0, 25
  sw t0, 20(sp)
  li t0, 26
  sw t0, 24(sp)
  li t0, 0
  sw t0, 32(sp)
  j while.cond

while.cond:
  lw t0, 32(sp)
  sw t0, 36(sp)
  lw t0, 36(sp)
  li t1, 8
  blt t0, t1, while.body
  j while.end

while.body:
  sw t3, 44(sp)
  sw s0, 48(sp)
  lw t0, 44(sp)
  lw t1, 48(sp)
  mul t0, t0, t1
  sw t0, 52(sp)
  sw s1, 56(sp)
  sw s2, 60(sp)
  lw t0, 56(sp)
  lw t1, 60(sp)
  rem t0, t0, t1
  sw t0, 64(sp)
  lw t0, 52(sp)
  lw t1, 64(sp)
  add t0, t0, t1
  sw t0, 68(sp)
  sw s3, 72(sp)
  sw s4, 76(sp)
  lw t0, 72(sp)
  lw t1, 76(sp)
  div t0, t0, t1
  sw t0, 80(sp)
  lw t0, 68(sp)
  lw t1, 80(sp)
  sub t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 28(sp)
  lw t0, 28(sp)
  sw t0, 88(sp)
  lw t0, 88(sp)
  li t1, 50
  bgt t0, t1, if.then
  j if.else38

if.then:
  lw t0, 28(sp)
  sw t0, 96(sp)
  sw s5, 100(sp)
  sw s6, 104(sp)
  lw t0, 100(sp)
  lw t1, 104(sp)
  add t0, t0, t1
  sw t0, 108(sp)
  lw t0, 96(sp)
  lw t1, 108(sp)
  mul t0, t0, t1
  sw t0, 112(sp)
  sw s7, 116(sp)
  lw t0, 112(sp)
  lw t1, 116(sp)
  div t0, t0, t1
  sw t0, 120(sp)
  lw t0, 120(sp)
  sw t0, 28(sp)
  lw t0, 28(sp)
  sw t0, 124(sp)
  lw t0, 124(sp)
  li t1, 100
  blt t0, t1, if.then18
  j if.else

if.then18:
  sw s8, 132(sp)
  sw s9, 136(sp)
  sw s10, 140(sp)
  lw t0, 136(sp)
  lw t1, 140(sp)
  mul t0, t0, t1
  sw t0, 144(sp)
  sw s11, 148(sp)
  lw t0, 144(sp)
  lw t1, 148(sp)
  rem t0, t0, t1
  sw t0, 152(sp)
  lw t0, 132(sp)
  lw t1, 152(sp)
  add t0, t0, t1
  sw t0, 156(sp)
  lw t0, 156(sp)
  mv s8, t0
  j if.end37

if.else:
  sw a1, 160(sp)
  sw a2, 164(sp)
  sw a3, 168(sp)
  lw t0, 164(sp)
  lw t1, 168(sp)
  mul t0, t0, t1
  sw t0, 172(sp)
  sw a4, 176(sp)
  lw t0, 172(sp)
  lw t1, 176(sp)
  div t0, t0, t1
  sw t0, 180(sp)
  lw t0, 160(sp)
  lw t1, 180(sp)
  sub t0, t0, t1
  sw t0, 184(sp)
  lw t0, 184(sp)
  mv a1, t0
  sw a1, 188(sp)
  lw t0, 188(sp)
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
  sw a5, 196(sp)
  sw a6, 200(sp)
  lw t0, 0(sp)
  sw t0, 204(sp)
  lw t0, 200(sp)
  lw t1, 204(sp)
  sub t0, t0, t1
  sw t0, 208(sp)
  lw t0, 4(sp)
  sw t0, 212(sp)
  lw t0, 208(sp)
  lw t1, 212(sp)
  mul t0, t0, t1
  sw t0, 216(sp)
  lw t0, 196(sp)
  lw t1, 216(sp)
  add t0, t0, t1
  sw t0, 220(sp)
  lw t0, 220(sp)
  mv a5, t0
  sw a5, 224(sp)
  lw t0, 224(sp)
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
  lw t0, 12(sp)
  sw t0, 232(sp)
  lw t0, 16(sp)
  sw t0, 236(sp)
  lw t0, 232(sp)
  lw t1, 236(sp)
  mul t0, t0, t1
  sw t0, 240(sp)
  lw t0, 20(sp)
  sw t0, 244(sp)
  lw t0, 240(sp)
  lw t1, 244(sp)
  rem t0, t0, t1
  sw t0, 248(sp)
  lw t0, 24(sp)
  sw t0, 252(sp)
  lw t0, 248(sp)
  lw t1, 252(sp)
  add t0, t0, t1
  sw t0, 256(sp)
  lw t0, 256(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 260(sp)
  lw t0, 260(sp)
  li t1, 2
  div t0, t0, t1
  sw t0, 264(sp)
  lw t0, 32(sp)
  sw t0, 268(sp)
  lw t0, 268(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 272(sp)
  lw t0, 264(sp)
  lw t1, 272(sp)
  mul t0, t0, t1
  sw t0, 276(sp)
  lw t0, 276(sp)
  sw t0, 24(sp)
  lw t0, 32(sp)
  sw t0, 280(sp)
  lw t0, 280(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 284(sp)
  lw t0, 284(sp)
  sw t0, 32(sp)
  j while.cond

while.end:
  lw t0, 28(sp)
  mv a6, t0
  lw t0, 24(sp)
  mv a5, t0
  add a4, a6, a5
  mv a0, a4

  addi sp, sp, 288
  li a7, 93
  ecall
