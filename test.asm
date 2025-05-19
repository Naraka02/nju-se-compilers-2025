    .section .text
    .globl _start
_start:
    j main

  .text
  .globl main
main:
  addi sp, sp, -272
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv t4, t0
  li t0, 3
  mv s0, t0
  li t0, 4
  mv s1, t0
  li t0, 5
  mv s2, t0
  li t0, 6
  mv s3, t0
  li t0, 7
  mv s4, t0
  li t0, 8
  mv s5, t0
  li t0, 9
  mv s6, t0
  li t0, 10
  mv s7, t0
  li t0, 11
  mv s8, t0
  li t0, 12
  mv s9, t0
  li t0, 13
  mv s10, t0
  li t0, 14
  mv s11, t0
  li t0, 15
  mv a0, t0
  li t0, 16
  mv a1, t0
  li t0, 17
  mv a2, t0
  li t0, 18
  mv a3, t0
  li t0, 19
  mv a4, t0
  li t0, 20
  mv a5, t0
  li t0, 21
  mv a6, t0
  li t0, 22
  mv a7, t0
  li t0, 23
  mv t5, t0
  li t0, 24
  mv t6, t0
  li t0, 25
  sw t0, 0(sp)
  li t0, 26
  sw t0, 4(sp)
  li t0, 0
  sw t0, 12(sp)
  j while.cond

while.cond:
  lw t0, 12(sp)
  sw t0, 16(sp)
  lw t0, 16(sp)
  li t1, 8
  slt t0, t0, t1
  sw t0, 20(sp)
  lw t2, 20(sp)
  bnez t2, while.body
  j while.end

while.body:
  sw t3, 24(sp)
  sw t4, 28(sp)
  lw t0, 24(sp)
  lw t1, 28(sp)
  mul t5, t0, t1
  sw t5, 32(sp)
  sw s0, 36(sp)
  sw s1, 40(sp)
  lw t0, 36(sp)
  lw t1, 40(sp)
  rem t5, t0, t1
  sw t5, 44(sp)
  lw t0, 32(sp)
  lw t1, 44(sp)
  add t5, t0, t1
  sw t5, 48(sp)
  sw s2, 52(sp)
  sw s3, 56(sp)
  lw t0, 52(sp)
  lw t1, 56(sp)
  div t5, t0, t1
  sw t5, 60(sp)
  lw t0, 48(sp)
  lw t1, 60(sp)
  sub t5, t0, t1
  sw t5, 64(sp)
  lw t0, 64(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 72(sp)
  lw t2, 72(sp)
  bnez t2, if.then
  j if.else38

if.then:
  lw t0, 8(sp)
  sw t0, 76(sp)
  sw s4, 80(sp)
  sw s5, 84(sp)
  lw t0, 80(sp)
  lw t1, 84(sp)
  add t5, t0, t1
  sw t5, 88(sp)
  lw t0, 76(sp)
  lw t1, 88(sp)
  mul t5, t0, t1
  sw t5, 92(sp)
  sw s6, 96(sp)
  lw t0, 92(sp)
  lw t1, 96(sp)
  div t5, t0, t1
  sw t5, 100(sp)
  lw t0, 100(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t1, 100
  slt t0, t0, t1
  sw t0, 108(sp)
  lw t2, 108(sp)
  bnez t2, if.then18
  j if.else

if.then18:
  sw s7, 112(sp)
  sw s8, 116(sp)
  sw s9, 120(sp)
  lw t0, 116(sp)
  lw t1, 120(sp)
  mul t5, t0, t1
  sw t5, 124(sp)
  sw s10, 128(sp)
  lw t0, 124(sp)
  lw t1, 128(sp)
  rem t5, t0, t1
  sw t5, 132(sp)
  lw t0, 112(sp)
  lw t1, 132(sp)
  add t5, t0, t1
  sw t5, 136(sp)
  lw t0, 136(sp)
  mv s7, t0
  j if.end37

if.else:
  sw s11, 140(sp)
  sw a0, 144(sp)
  sw a1, 148(sp)
  lw t0, 144(sp)
  lw t1, 148(sp)
  mul t5, t0, t1
  sw t5, 152(sp)
  sw a2, 156(sp)
  lw t0, 152(sp)
  lw t1, 156(sp)
  div t5, t0, t1
  sw t5, 160(sp)
  lw t0, 140(sp)
  lw t1, 160(sp)
  sub t5, t0, t1
  sw t5, 164(sp)
  lw t0, 164(sp)
  mv s11, t0
  sw s11, 168(sp)
  lw t0, 168(sp)
  li t1, 0
  slt t0, t0, t1
  sw t0, 172(sp)
  lw t2, 172(sp)
  bnez t2, if.then35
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
  sw a3, 176(sp)
  sw a4, 180(sp)
  sw a5, 184(sp)
  lw t0, 180(sp)
  lw t1, 184(sp)
  sub t5, t0, t1
  sw t5, 188(sp)
  sw a6, 192(sp)
  lw t0, 188(sp)
  lw t1, 192(sp)
  mul t5, t0, t1
  sw t5, 196(sp)
  lw t0, 176(sp)
  lw t1, 196(sp)
  add t5, t0, t1
  sw t5, 200(sp)
  lw t0, 200(sp)
  mv a3, t0
  sw a3, 204(sp)
  lw t0, 204(sp)
  li t1, 200
  slt t0, t1, t0
  sw t0, 208(sp)
  lw t2, 208(sp)
  bnez t2, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  sw t5, 212(sp)
  sw t6, 216(sp)
  lw t0, 212(sp)
  lw t1, 216(sp)
  mul t5, t0, t1
  sw t5, 220(sp)
  lw t0, 0(sp)
  sw t0, 224(sp)
  lw t0, 220(sp)
  lw t1, 224(sp)
  rem t5, t0, t1
  sw t5, 228(sp)
  lw t0, 4(sp)
  sw t0, 232(sp)
  lw t0, 228(sp)
  lw t1, 232(sp)
  add t5, t0, t1
  sw t5, 236(sp)
  lw t0, 236(sp)
  mv a7, t0
  sw a7, 240(sp)
  lw t0, 240(sp)
  li t1, 2
  div t5, t0, t1
  sw t5, 244(sp)
  lw t0, 12(sp)
  sw t0, 248(sp)
  lw t0, 248(sp)
  li t1, 3
  rem t5, t0, t1
  sw t5, 252(sp)
  lw t0, 244(sp)
  lw t1, 252(sp)
  mul t5, t0, t1
  sw t5, 256(sp)
  lw t0, 256(sp)
  sw t0, 4(sp)
  lw t0, 12(sp)
  sw t0, 260(sp)
  lw t0, 260(sp)
  li t1, 1
  add t5, t0, t1
  sw t5, 264(sp)
  lw t0, 264(sp)
  sw t0, 12(sp)
  j while.cond

while.end:
  lw t0, 8(sp)
  mv t6, t0
  lw t0, 4(sp)
  mv t5, t0
  add a7, t6, t5
  mv a0, a7

done:
  addi sp, sp, 272
  li a7, 93
  ecall
