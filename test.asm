  .text
  .globl main
main:
  addi sp, sp, -256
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
  mv s5, t0
  li t0, 11
  mv s6, t0
  li t0, 12
  mv s7, t0
  li t0, 13
  mv s8, t0
  li t0, 14
  mv s9, t0
  li t0, 15
  mv s10, t0
  li t0, 16
  mv s11, t0
  li t0, 17
  mv a0, t0
  li t0, 18
  mv a1, t0
  li t0, 19
  mv a2, t0
  li t0, 20
  mv a3, t0
  li t0, 21
  mv a4, t0
  li t0, 22
  mv a5, t0
  li t0, 23
  mv a6, t0
  li t0, 24
  mv a7, t0
  li t0, 25
  mv t5, t0
  li t0, 26
  sw t0, 0(sp)
  li t0, 0
  mv t6, t0
  j while.cond

while.cond:
  sw t6, 8(sp)
  lw t0, 8(sp)
  li t1, 8
  slt t0, t0, t1
  sw t0, 12(sp)
  lw t2, 12(sp)
  bnez t2, while.body
  j while.end

while.body:
  sw t3, 16(sp)
  sw t4, 20(sp)
  lw t0, 16(sp)
  lw t1, 20(sp)
  mul t5, t0, t1
  sw t5, 24(sp)
  sw s0, 28(sp)
  sw s1, 32(sp)
  lw t0, 28(sp)
  lw t1, 32(sp)
  rem t5, t0, t1
  sw t5, 36(sp)
  lw t0, 24(sp)
  lw t1, 36(sp)
  add t5, t0, t1
  sw t5, 40(sp)
  sw s2, 44(sp)
  sw s3, 48(sp)
  lw t0, 44(sp)
  lw t1, 48(sp)
  div t5, t0, t1
  sw t5, 52(sp)
  lw t0, 40(sp)
  lw t1, 52(sp)
  sub t5, t0, t1
  sw t5, 56(sp)
  lw t0, 56(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 60(sp)
  lw t0, 60(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 64(sp)
  lw t2, 64(sp)
  bnez t2, if.then
  j if.else35

if.then:
  lw t0, 4(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  li t1, 13
  mul t5, t0, t1
  sw t5, 72(sp)
  sw s4, 76(sp)
  lw t0, 72(sp)
  lw t1, 76(sp)
  div t5, t0, t1
  sw t5, 80(sp)
  lw t0, 80(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 84(sp)
  lw t0, 84(sp)
  li t1, 100
  slt t0, t0, t1
  sw t0, 88(sp)
  lw t2, 88(sp)
  bnez t2, if.then15
  j if.else

if.then15:
  sw s5, 92(sp)
  sw s6, 96(sp)
  sw s7, 100(sp)
  lw t0, 96(sp)
  lw t1, 100(sp)
  mul t5, t0, t1
  sw t5, 104(sp)
  sw s8, 108(sp)
  lw t0, 104(sp)
  lw t1, 108(sp)
  rem t5, t0, t1
  sw t5, 112(sp)
  lw t0, 92(sp)
  lw t1, 112(sp)
  add t5, t0, t1
  sw t5, 116(sp)
  lw t0, 116(sp)
  mv s5, t0
  j if.end34

if.else:
  sw s9, 120(sp)
  sw s10, 124(sp)
  sw s11, 128(sp)
  lw t0, 124(sp)
  lw t1, 128(sp)
  mul t5, t0, t1
  sw t5, 132(sp)
  sw a0, 136(sp)
  lw t0, 132(sp)
  lw t1, 136(sp)
  div t5, t0, t1
  sw t5, 140(sp)
  lw t0, 120(sp)
  lw t1, 140(sp)
  sub t5, t0, t1
  sw t5, 144(sp)
  lw t0, 144(sp)
  mv s9, t0
  sw s9, 148(sp)
  lw t0, 148(sp)
  li t1, 0
  slt t0, t0, t1
  sw t0, 152(sp)
  lw t2, 152(sp)
  bnez t2, if.then32
  j if.else33

if.then32:
  j while.end

if.else33:
  j if.end

if.end:
  j if.end34

if.end34:
  j if.end48

if.else35:
  sw a1, 156(sp)
  sw a2, 160(sp)
  sw a3, 164(sp)
  lw t0, 160(sp)
  lw t1, 164(sp)
  sub t5, t0, t1
  sw t5, 168(sp)
  sw a4, 172(sp)
  lw t0, 168(sp)
  lw t1, 172(sp)
  mul t5, t0, t1
  sw t5, 176(sp)
  lw t0, 156(sp)
  lw t1, 176(sp)
  add t5, t0, t1
  sw t5, 180(sp)
  lw t0, 180(sp)
  mv a1, t0
  sw a1, 184(sp)
  lw t0, 184(sp)
  li t1, 200
  slt t0, t1, t0
  sw t0, 188(sp)
  lw t2, 188(sp)
  bnez t2, if.then45
  j if.else46

if.then45:
  j while.cond

if.else46:
  j if.end47

if.end47:
  j if.end48

if.end48:
  sw a6, 192(sp)
  sw a7, 196(sp)
  lw t0, 192(sp)
  lw t1, 196(sp)
  mul t5, t0, t1
  sw t5, 200(sp)
  sw t5, 204(sp)
  lw t0, 200(sp)
  lw t1, 204(sp)
  rem t5, t0, t1
  sw t5, 208(sp)
  lw t0, 0(sp)
  sw t0, 212(sp)
  lw t0, 208(sp)
  lw t1, 212(sp)
  add t5, t0, t1
  sw t5, 216(sp)
  lw t0, 216(sp)
  mv a5, t0
  sw a5, 220(sp)
  lw t0, 220(sp)
  li t1, 2
  div t5, t0, t1
  sw t5, 224(sp)
  sw t6, 228(sp)
  lw t0, 228(sp)
  li t1, 3
  rem t5, t0, t1
  sw t5, 232(sp)
  lw t0, 224(sp)
  lw t1, 232(sp)
  mul t5, t0, t1
  sw t5, 236(sp)
  lw t0, 236(sp)
  sw t0, 0(sp)
  sw t6, 240(sp)
  lw t0, 240(sp)
  li t1, 1
  add t5, t0, t1
  sw t5, 244(sp)
  lw t0, 244(sp)
  mv t6, t0
  j while.cond

while.end:
  lw t0, 4(sp)
  mv t6, t0
  lw t0, 0(sp)
  mv t5, t0
  add a7, t6, t5
  mv a0, a7

done:
  addi sp, sp, 256
  li a7, 93
  ecall
