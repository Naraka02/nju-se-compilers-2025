  .text
  .globl main
main:
  addi sp, sp, -240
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
  mv s4, t0
  li t0, 9
  mv s4, t0
  li t0, 10
  mv s4, t0
  li t0, 11
  mv s5, t0
  li t0, 12
  mv s6, t0
  li t0, 13
  mv s7, t0
  li t0, 14
  mv s8, t0
  li t0, 15
  mv s9, t0
  li t0, 16
  mv s10, t0
  li t0, 17
  mv s11, t0
  li t0, 18
  mv a0, t0
  li t0, 19
  mv a1, t0
  li t0, 20
  mv a2, t0
  li t0, 21
  mv a3, t0
  li t0, 22
  mv a4, t0
  li t0, 23
  mv a5, t0
  li t0, 24
  mv a6, t0
  li t0, 25
  mv a7, t0
  li t0, 26
  sw t0, 0(sp)
  li t0, 0
  mv t5, t0
  j while.cond

while.cond:
  mv t6, t5
  li t1, 8
  slt t0, t6, t1
  sw t0, 8(sp)
  lw t2, 8(sp)
  bnez t2, while.body
  j while.end

while.body:
  sw t3, 12(sp)
  sw t4, 16(sp)
  lw t0, 12(sp)
  lw t1, 16(sp)
  mul t5, t0, t1
  sw t5, 20(sp)
  sw s0, 24(sp)
  sw s1, 28(sp)
  lw t0, 24(sp)
  lw t1, 28(sp)
  rem t5, t0, t1
  sw t5, 32(sp)
  lw t0, 20(sp)
  lw t1, 32(sp)
  add t5, t0, t1
  sw t5, 36(sp)
  sw s2, 40(sp)
  sw s3, 44(sp)
  lw t0, 40(sp)
  lw t1, 44(sp)
  div t5, t0, t1
  sw t5, 48(sp)
  lw t0, 36(sp)
  lw t1, 48(sp)
  sub t5, t0, t1
  sw t5, 52(sp)
  lw t0, 52(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 56(sp)
  lw t0, 56(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 60(sp)
  lw t2, 60(sp)
  bnez t2, if.then
  j if.else34

if.then:
  lw t0, 4(sp)
  sw t0, 64(sp)
  lw t0, 64(sp)
  li t1, 13
  mul t5, t0, t1
  sw t5, 68(sp)
  lw t0, 68(sp)
  li t1, 9
  div t5, t0, t1
  sw t5, 72(sp)
  lw t0, 72(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 76(sp)
  lw t0, 76(sp)
  li t1, 100
  slt t0, t0, t1
  sw t0, 80(sp)
  lw t2, 80(sp)
  bnez t2, if.then14
  j if.else

if.then14:
  sw s4, 84(sp)
  sw s5, 88(sp)
  sw s6, 92(sp)
  lw t0, 88(sp)
  lw t1, 92(sp)
  mul t5, t0, t1
  sw t5, 96(sp)
  sw s7, 100(sp)
  lw t0, 96(sp)
  lw t1, 100(sp)
  rem t5, t0, t1
  sw t5, 104(sp)
  lw t0, 84(sp)
  lw t1, 104(sp)
  add t5, t0, t1
  sw t5, 108(sp)
  lw t0, 108(sp)
  mv s4, t0
  j if.end33

if.else:
  sw s8, 112(sp)
  sw s9, 116(sp)
  sw s10, 120(sp)
  lw t0, 116(sp)
  lw t1, 120(sp)
  mul t5, t0, t1
  sw t5, 124(sp)
  sw s11, 128(sp)
  lw t0, 124(sp)
  lw t1, 128(sp)
  div t5, t0, t1
  sw t5, 132(sp)
  lw t0, 112(sp)
  lw t1, 132(sp)
  sub t5, t0, t1
  sw t5, 136(sp)
  lw t0, 136(sp)
  mv s8, t0
  sw s8, 140(sp)
  lw t0, 140(sp)
  li t1, 0
  slt t0, t0, t1
  sw t0, 144(sp)
  lw t2, 144(sp)
  bnez t2, if.then31
  j if.else32

if.then31:
  j while.end

if.else32:
  j if.end

if.end:
  j if.end33

if.end33:
  j if.end47

if.else34:
  sw a0, 148(sp)
  sw a1, 152(sp)
  sw a2, 156(sp)
  lw t0, 152(sp)
  lw t1, 156(sp)
  sub t5, t0, t1
  sw t5, 160(sp)
  sw a3, 164(sp)
  lw t0, 160(sp)
  lw t1, 164(sp)
  mul t5, t0, t1
  sw t5, 168(sp)
  lw t0, 148(sp)
  lw t1, 168(sp)
  add t5, t0, t1
  sw t5, 172(sp)
  lw t0, 172(sp)
  mv a0, t0
  sw a0, 176(sp)
  lw t0, 176(sp)
  li t1, 200
  slt t0, t1, t0
  sw t0, 180(sp)
  lw t2, 180(sp)
  bnez t2, if.then44
  j if.else45

if.then44:
  j while.cond

if.else45:
  j if.end46

if.end46:
  j if.end47

if.end47:
  sw a5, 184(sp)
  sw a6, 188(sp)
  lw t0, 184(sp)
  lw t1, 188(sp)
  mul t5, t0, t1
  sw t5, 192(sp)
  sw a7, 196(sp)
  lw t0, 192(sp)
  lw t1, 196(sp)
  rem t5, t0, t1
  sw t5, 200(sp)
  lw t0, 0(sp)
  sw t0, 204(sp)
  lw t0, 200(sp)
  lw t1, 204(sp)
  add t5, t0, t1
  sw t5, 208(sp)
  lw t0, 208(sp)
  mv a4, t0
  sw a4, 212(sp)
  lw t0, 212(sp)
  li t1, 2
  div t5, t0, t1
  sw t5, 216(sp)
  sw t5, 220(sp)
  lw t0, 220(sp)
  li t1, 3
  rem t5, t0, t1
  sw t5, 224(sp)
  lw t0, 216(sp)
  lw t1, 224(sp)
  mul t5, t0, t1
  sw t5, 228(sp)
  lw t0, 228(sp)
  sw t0, 0(sp)
  sw t5, 232(sp)
  lw t0, 232(sp)
  li t1, 1
  add t5, t0, t1
  sw t5, 236(sp)
  lw t0, 236(sp)
  mv t5, t0
  j while.cond

while.end:
  lw t0, 4(sp)
  mv t6, t0
  lw t0, 0(sp)
  mv t5, t0
  add a7, t6, t5
  mv a0, a7

done:
  addi sp, sp, 240
  li a7, 93
  ecall
