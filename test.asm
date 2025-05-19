  .text
  .globl main
main:
  addi sp, sp, -224
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv t3, t0
  li t0, 3
  mv t3, t0
  li t0, 4
  mv t4, t0
  li t0, 5
  mv s0, t0
  li t0, 6
  mv s1, t0
  li t0, 7
  mv s2, t0
  li t0, 8
  mv s2, t0
  li t0, 9
  mv s2, t0
  li t0, 10
  mv s2, t0
  li t0, 11
  mv s3, t0
  li t0, 12
  mv s4, t0
  li t0, 13
  mv s5, t0
  li t0, 14
  mv s6, t0
  li t0, 15
  mv s7, t0
  li t0, 16
  mv s8, t0
  li t0, 17
  mv s9, t0
  li t0, 18
  mv s10, t0
  li t0, 19
  mv s11, t0
  li t0, 20
  mv a0, t0
  li t0, 21
  mv a1, t0
  li t0, 22
  mv a2, t0
  li t0, 23
  mv a3, t0
  li t0, 24
  mv a4, t0
  li t0, 25
  mv a5, t0
  li t0, 26
  sw t0, 0(sp)
  li t0, 0
  mv t5, t0
  j while.cond

while.cond:
  mv t6, t5
  li t1, 8
  slt a6, t6, t1
  bnez a6, while.body
  j while.end

while.body:
  mv a7, t3
  sw t4, 8(sp)
  lw t1, 8(sp)
  rem t5, a7, t1
  sw t5, 12(sp)
  li t0, 2
  lw t1, 12(sp)
  add t5, t0, t1
  sw t5, 16(sp)
  sw s0, 20(sp)
  sw s1, 24(sp)
  lw t0, 20(sp)
  lw t1, 24(sp)
  div t5, t0, t1
  sw t5, 28(sp)
  lw t0, 16(sp)
  lw t1, 28(sp)
  sub t5, t0, t1
  sw t5, 32(sp)
  lw t0, 32(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 36(sp)
  lw t0, 36(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 40(sp)
  lw t2, 40(sp)
  bnez t2, if.then
  j if.else31

if.then:
  lw t0, 4(sp)
  sw t0, 44(sp)
  lw t0, 44(sp)
  li t1, 13
  mul t5, t0, t1
  sw t5, 48(sp)
  lw t0, 48(sp)
  li t1, 9
  div t5, t0, t1
  sw t5, 52(sp)
  lw t0, 52(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 56(sp)
  lw t0, 56(sp)
  li t1, 100
  slt t0, t0, t1
  sw t0, 60(sp)
  lw t2, 60(sp)
  bnez t2, if.then11
  j if.else

if.then11:
  sw s2, 64(sp)
  sw s3, 68(sp)
  sw s4, 72(sp)
  lw t0, 68(sp)
  lw t1, 72(sp)
  mul t5, t0, t1
  sw t5, 76(sp)
  sw s5, 80(sp)
  lw t0, 76(sp)
  lw t1, 80(sp)
  rem t5, t0, t1
  sw t5, 84(sp)
  lw t0, 64(sp)
  lw t1, 84(sp)
  add t5, t0, t1
  sw t5, 88(sp)
  lw t0, 88(sp)
  mv s2, t0
  j if.end30

if.else:
  sw s6, 92(sp)
  sw s7, 96(sp)
  sw s8, 100(sp)
  lw t0, 96(sp)
  lw t1, 100(sp)
  mul t5, t0, t1
  sw t5, 104(sp)
  sw s9, 108(sp)
  lw t0, 104(sp)
  lw t1, 108(sp)
  div t5, t0, t1
  sw t5, 112(sp)
  lw t0, 92(sp)
  lw t1, 112(sp)
  sub t5, t0, t1
  sw t5, 116(sp)
  lw t0, 116(sp)
  mv s6, t0
  sw s6, 120(sp)
  lw t0, 120(sp)
  li t1, 0
  slt t0, t0, t1
  sw t0, 124(sp)
  lw t2, 124(sp)
  bnez t2, if.then28
  j if.else29

if.then28:
  j while.end

if.else29:
  j if.end

if.end:
  j if.end30

if.end30:
  j if.end44

if.else31:
  sw s10, 128(sp)
  sw s11, 132(sp)
  sw a0, 136(sp)
  lw t0, 132(sp)
  lw t1, 136(sp)
  sub t5, t0, t1
  sw t5, 140(sp)
  sw a1, 144(sp)
  lw t0, 140(sp)
  lw t1, 144(sp)
  mul t5, t0, t1
  sw t5, 148(sp)
  lw t0, 128(sp)
  lw t1, 148(sp)
  add t5, t0, t1
  sw t5, 152(sp)
  lw t0, 152(sp)
  mv s10, t0
  sw s10, 156(sp)
  lw t0, 156(sp)
  li t1, 200
  slt t0, t1, t0
  sw t0, 160(sp)
  lw t2, 160(sp)
  bnez t2, if.then41
  j if.else42

if.then41:
  j while.cond

if.else42:
  j if.end43

if.end43:
  j if.end44

if.end44:
  sw a3, 164(sp)
  sw a4, 168(sp)
  lw t0, 164(sp)
  lw t1, 168(sp)
  mul t5, t0, t1
  sw t5, 172(sp)
  sw a5, 176(sp)
  lw t0, 172(sp)
  lw t1, 176(sp)
  rem t5, t0, t1
  sw t5, 180(sp)
  lw t0, 0(sp)
  sw t0, 184(sp)
  lw t0, 180(sp)
  lw t1, 184(sp)
  add t5, t0, t1
  sw t5, 188(sp)
  lw t0, 188(sp)
  mv a2, t0
  sw a2, 192(sp)
  lw t0, 192(sp)
  li t1, 2
  div t5, t0, t1
  sw t5, 196(sp)
  sw t5, 200(sp)
  lw t0, 200(sp)
  li t1, 3
  rem t5, t0, t1
  sw t5, 204(sp)
  lw t0, 196(sp)
  lw t1, 204(sp)
  mul t5, t0, t1
  sw t5, 208(sp)
  lw t0, 208(sp)
  sw t0, 0(sp)
  sw t5, 212(sp)
  lw t0, 212(sp)
  li t1, 1
  add t5, t0, t1
  sw t5, 216(sp)
  lw t0, 216(sp)
  mv t5, t0
  j while.cond

while.end:
  lw t0, 4(sp)
  mv a7, t0
  lw t0, 0(sp)
  mv a6, t0
  add t6, a7, a6
  mv a0, t6

done:
  addi sp, sp, 224
  li a7, 93
  ecall
