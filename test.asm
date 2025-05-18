  .text
  .globl main
main:
  addi sp, sp, -224
mainEntry:
  li t0, 15
  sw t0, 0(sp)
  li t0, 3
  sw t0, 4(sp)
  lw t0, 0(sp)
  sw t0, 12(sp)
  lw t0, 4(sp)
  sw t0, 16(sp)
  lw t0, 12(sp)
  lw t1, 16(sp)
  add t0, t0, t1
  sw t0, 20(sp)
  lw t0, 20(sp)
  sw t0, 8(sp)
  lw t0, 0(sp)
  sw t0, 28(sp)
  lw t0, 4(sp)
  sw t0, 32(sp)
  lw t0, 28(sp)
  lw t1, 32(sp)
  sub t0, t0, t1
  sw t0, 36(sp)
  lw t0, 36(sp)
  sw t0, 24(sp)
  lw t0, 0(sp)
  sw t0, 44(sp)
  lw t0, 4(sp)
  sw t0, 48(sp)
  lw t0, 44(sp)
  lw t1, 48(sp)
  mul t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 40(sp)
  lw t0, 0(sp)
  sw t0, 60(sp)
  lw t0, 4(sp)
  sw t0, 64(sp)
  lw t0, 60(sp)
  lw t1, 64(sp)
  div t0, t0, t1
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 56(sp)
  lw t0, 0(sp)
  sw t0, 76(sp)
  lw t0, 4(sp)
  sw t0, 80(sp)
  lw t0, 76(sp)
  lw t1, 80(sp)
  rem t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 72(sp)
  li t0, 0
  sw t0, 88(sp)
  lw t0, 0(sp)
  sw t0, 92(sp)
  lw t0, 4(sp)
  sw t0, 96(sp)
  lw t0, 92(sp)
  lw t1, 96(sp)
  sgt t0, t0, t1
  sw t0, 100(sp)
  lw t0, 100(sp)
  bnez t0, if.then
  j if.else

if.then:
  li t0, 1
  sw t0, 88(sp)
  j if.end

if.else:
  li t0, -1
  sw t0, 88(sp)
  j if.end

if.end:
  li t0, 0
  sw t0, 104(sp)
  li t0, 0
  sw t0, 108(sp)
  j while.cond

while.cond:
  lw t0, 108(sp)
  sw t0, 112(sp)
  lw t0, 112(sp)
  li t1, 5
  slt t0, t0, t1
  sw t0, 116(sp)
  lw t0, 116(sp)
  bnez t0, while.body
  j while.end

while.body:
  lw t0, 104(sp)
  sw t0, 120(sp)
  lw t0, 108(sp)
  sw t0, 124(sp)
  lw t0, 120(sp)
  lw t1, 124(sp)
  add t0, t0, t1
  sw t0, 128(sp)
  lw t0, 128(sp)
  sw t0, 104(sp)
  lw t0, 108(sp)
  sw t0, 132(sp)
  lw t0, 132(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 136(sp)
  lw t0, 136(sp)
  sw t0, 108(sp)
  j while.cond

while.end:
  li t0, 0
  sw t0, 140(sp)
  lw t0, 8(sp)
  sw t0, 144(sp)
  lw t0, 144(sp)
  sw t0, 140(sp)
  lw t0, 140(sp)
  sw t0, 152(sp)
  lw t0, 152(sp)
  sw t0, 148(sp)
  lw t0, 8(sp)
  sw t0, 156(sp)
  lw t0, 156(sp)
  li t1, 18
  sub t0, t0, t1
  sw t0, 160(sp)
  lw t0, 24(sp)
  sw t0, 164(sp)
  lw t0, 164(sp)
  li t1, 12
  sub t0, t0, t1
  sw t0, 168(sp)
  lw t0, 160(sp)
  lw t1, 168(sp)
  add t0, t0, t1
  sw t0, 172(sp)
  lw t0, 40(sp)
  sw t0, 176(sp)
  lw t0, 176(sp)
  li t1, 45
  sub t0, t0, t1
  sw t0, 180(sp)
  lw t0, 172(sp)
  lw t1, 180(sp)
  add t0, t0, t1
  sw t0, 184(sp)
  lw t0, 104(sp)
  sw t0, 188(sp)
  lw t0, 188(sp)
  li t1, 10
  sub t0, t0, t1
  sw t0, 192(sp)
  lw t0, 184(sp)
  lw t1, 192(sp)
  add t0, t0, t1
  sw t0, 196(sp)
  lw t0, 88(sp)
  sw t0, 200(sp)
  lw t0, 200(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 204(sp)
  lw t0, 196(sp)
  lw t1, 204(sp)
  add t0, t0, t1
  sw t0, 208(sp)
  lw a0, 208(sp)

done:
  addi sp, sp, 224
  li a7, 93
  ecall
