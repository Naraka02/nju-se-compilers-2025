  .text
  .globl main
main:
  addi sp, sp, -208
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv t3, t0
  li t0, 3
  mv t3, t0
  li t0, 4
  mv t3, t0
  li t0, 5
  mv t3, t0
  li t0, 6
  mv t4, t0
  li t0, 7
  mv s0, t0
  li t0, 8
  mv s0, t0
  li t0, 9
  mv s0, t0
  li t0, 10
  mv s0, t0
  li t0, 11
  mv s1, t0
  li t0, 12
  mv s2, t0
  li t0, 13
  mv s3, t0
  li t0, 14
  mv s4, t0
  li t0, 15
  mv s5, t0
  li t0, 16
  mv s6, t0
  li t0, 17
  mv s7, t0
  li t0, 18
  mv s8, t0
  li t0, 19
  mv s9, t0
  li t0, 20
  mv s10, t0
  li t0, 21
  mv s11, t0
  li t0, 22
  mv a0, t0
  li t0, 23
  mv a1, t0
  li t0, 24
  mv a2, t0
  li t0, 25
  mv a3, t0
  li t0, 26
  sw t0, 0(sp)
  li t0, 0
  mv a6, t0
  j while.cond

while.cond:
  mv a7, a6
  li t1, 8
  slt t5, a7, t1
  bnez t5, while.body
  j while.end

while.body:
  mv t6, t3
  mv a4, t4
  div a5, t6, a4
  li t0, 5
  sub t5, t0, a5
  sw t5, 8(sp)
  lw t0, 8(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 12(sp)
  lw t0, 12(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 16(sp)
  lw t2, 16(sp)
  bnez t2, if.then
  j if.else27

if.then:
  lw t0, 4(sp)
  sw t0, 20(sp)
  lw t0, 20(sp)
  li t1, 13
  mul t5, t0, t1
  sw t5, 24(sp)
  lw t0, 24(sp)
  li t1, 9
  div t5, t0, t1
  sw t5, 28(sp)
  lw t0, 28(sp)
  sw t0, 4(sp)
  lw t0, 4(sp)
  sw t0, 32(sp)
  lw t0, 32(sp)
  li t1, 100
  slt t0, t0, t1
  sw t0, 36(sp)
  lw t2, 36(sp)
  bnez t2, if.then9
  j if.else

if.then9:
  sw s0, 40(sp)
  sw s1, 44(sp)
  sw s2, 48(sp)
  lw t0, 44(sp)
  lw t1, 48(sp)
  mul t5, t0, t1
  sw t5, 52(sp)
  sw s3, 56(sp)
  lw t0, 52(sp)
  lw t1, 56(sp)
  rem t5, t0, t1
  sw t5, 60(sp)
  lw t0, 40(sp)
  lw t1, 60(sp)
  add t5, t0, t1
  sw t5, 64(sp)
  lw t0, 64(sp)
  mv s0, t0
  j if.end26

if.else:
  sw s4, 68(sp)
  sw s5, 72(sp)
  sw s6, 76(sp)
  lw t0, 72(sp)
  lw t1, 76(sp)
  mul t5, t0, t1
  sw t5, 80(sp)
  sw s7, 84(sp)
  lw t0, 80(sp)
  lw t1, 84(sp)
  div t5, t0, t1
  sw t5, 88(sp)
  lw t0, 68(sp)
  lw t1, 88(sp)
  sub t5, t0, t1
  sw t5, 92(sp)
  lw t0, 92(sp)
  mv s4, t0
  sw s4, 96(sp)
  lw t0, 96(sp)
  li t1, 0
  slt t0, t0, t1
  sw t0, 100(sp)
  lw t2, 100(sp)
  bnez t2, if.then24
  j if.else25

if.then24:
  j while.end

if.else25:
  j if.end

if.end:
  j if.end26

if.end26:
  j if.end40

if.else27:
  sw s8, 104(sp)
  sw s9, 108(sp)
  sw s10, 112(sp)
  lw t0, 108(sp)
  lw t1, 112(sp)
  sub t5, t0, t1
  sw t5, 116(sp)
  sw s11, 120(sp)
  lw t0, 116(sp)
  lw t1, 120(sp)
  mul t5, t0, t1
  sw t5, 124(sp)
  lw t0, 104(sp)
  lw t1, 124(sp)
  add t5, t0, t1
  sw t5, 128(sp)
  lw t0, 128(sp)
  mv s8, t0
  sw s8, 132(sp)
  lw t0, 132(sp)
  li t1, 200
  slt t0, t1, t0
  sw t0, 136(sp)
  lw t2, 136(sp)
  bnez t2, if.then37
  j if.else38

if.then37:
  j while.cond

if.else38:
  j if.end39

if.end39:
  j if.end40

if.end40:
  sw a1, 140(sp)
  sw a2, 144(sp)
  lw t0, 140(sp)
  lw t1, 144(sp)
  mul t5, t0, t1
  sw t5, 148(sp)
  sw a3, 152(sp)
  lw t0, 148(sp)
  lw t1, 152(sp)
  rem t5, t0, t1
  sw t5, 156(sp)
  lw t0, 0(sp)
  sw t0, 160(sp)
  lw t0, 156(sp)
  lw t1, 160(sp)
  add t5, t0, t1
  sw t5, 164(sp)
  lw t0, 164(sp)
  mv a0, t0
  sw a0, 168(sp)
  lw t0, 168(sp)
  li t1, 2
  div t5, t0, t1
  sw t5, 172(sp)
  sw a6, 176(sp)
  lw t0, 176(sp)
  li t1, 3
  rem t5, t0, t1
  sw t5, 180(sp)
  lw t0, 172(sp)
  lw t1, 180(sp)
  mul t5, t0, t1
  sw t5, 184(sp)
  lw t0, 184(sp)
  sw t0, 0(sp)
  sw a6, 188(sp)
  lw t0, 188(sp)
  li t1, 1
  add t5, t0, t1
  sw t5, 192(sp)
  lw t0, 192(sp)
  mv a6, t0
  j while.cond

while.end:
  lw t0, 4(sp)
  mv a5, t0
  lw t0, 0(sp)
  mv a4, t0
  add t6, a5, a4
  mv a0, t6

done:
  addi sp, sp, 208
  li a7, 93
  ecall
