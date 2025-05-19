  .text
  .globl main
main:
  addi sp, sp, -336
mainEntry:
  li t0, 0
  sw t0, 4(sp)
  li t0, 5
  mv t3, t0
  li t0, 0
  sw t0, 0(sp)
  j while.cond

while.cond:
  lw t0, 4(sp)
  mv s0, t0
  mv s1, t3
  slt s2, s0, s1
  bnez s2, while.body
  j while.end

while.body:
  li t0, 10
  mv s3, t0
  li t0, 10
  mv s4, t0
  li t0, 10
  mv s5, t0
  li t0, 10
  mv s6, t0
  li t0, 10
  mv s7, t0
  li t0, 10
  mv s8, t0
  li t0, 10
  mv s9, t0
  li t0, 10
  mv s10, t0
  li t0, 10
  mv s11, t0
  li t0, 10
  mv a0, t0
  li t0, 10
  mv a1, t0
  li t0, 10
  mv a2, t0
  li t0, 10
  mv a3, t0
  li t0, 10
  mv a4, t0
  li t0, 10
  mv a5, t0
  li t0, 10
  mv a6, t0
  li t0, 10
  mv a7, t0
  li t0, 10
  mv t5, t0
  li t0, 10
  mv t6, t0
  li t0, 10
  mv t4, t0
  li t0, 10
  mv t2, t0
  li t0, 10
  sw t0, 8(sp)
  li t0, 10
  sw t0, 12(sp)
  li t0, 10
  sw t0, 16(sp)
  li t0, 10
  sw t0, 20(sp)
  li t0, 10
  sw t0, 24(sp)
  li t0, 10
  sw t0, 28(sp)
  li t0, 10
  sw t0, 32(sp)
  li t0, 10
  sw t0, 36(sp)
  li t0, 10
  sw t0, 40(sp)
  li t0, 10
  sw t0, 44(sp)
  li t0, 10
  sw t0, 48(sp)
  lw t0, 0(sp)
  sw t0, 52(sp)
  sw s3, 56(sp)
  lw t0, 52(sp)
  lw t1, 56(sp)
  add t0, t0, t1
  sw t0, 60(sp)
  sw s4, 64(sp)
  lw t0, 60(sp)
  lw t1, 64(sp)
  add t0, t0, t1
  sw t0, 68(sp)
  sw s5, 72(sp)
  lw t0, 68(sp)
  lw t1, 72(sp)
  add t0, t0, t1
  sw t0, 76(sp)
  sw s6, 80(sp)
  lw t0, 76(sp)
  lw t1, 80(sp)
  add t0, t0, t1
  sw t0, 84(sp)
  sw s7, 88(sp)
  lw t0, 84(sp)
  lw t1, 88(sp)
  add t0, t0, t1
  sw t0, 92(sp)
  sw s8, 96(sp)
  lw t0, 92(sp)
  lw t1, 96(sp)
  add t0, t0, t1
  sw t0, 100(sp)
  sw s9, 104(sp)
  lw t0, 100(sp)
  lw t1, 104(sp)
  add t0, t0, t1
  sw t0, 108(sp)
  sw s10, 112(sp)
  lw t0, 108(sp)
  lw t1, 112(sp)
  add t0, t0, t1
  sw t0, 116(sp)
  sw s11, 120(sp)
  lw t0, 116(sp)
  lw t1, 120(sp)
  add t0, t0, t1
  sw t0, 124(sp)
  lw t0, 124(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 128(sp)
  sw a0, 132(sp)
  lw t0, 128(sp)
  lw t1, 132(sp)
  add t0, t0, t1
  sw t0, 136(sp)
  sw a1, 140(sp)
  lw t0, 136(sp)
  lw t1, 140(sp)
  add t0, t0, t1
  sw t0, 144(sp)
  sw a2, 148(sp)
  lw t0, 144(sp)
  lw t1, 148(sp)
  add t0, t0, t1
  sw t0, 152(sp)
  sw a3, 156(sp)
  lw t0, 152(sp)
  lw t1, 156(sp)
  add t0, t0, t1
  sw t0, 160(sp)
  sw a4, 164(sp)
  lw t0, 160(sp)
  lw t1, 164(sp)
  add t0, t0, t1
  sw t0, 168(sp)
  sw a5, 172(sp)
  lw t0, 168(sp)
  lw t1, 172(sp)
  add t0, t0, t1
  sw t0, 176(sp)
  sw a6, 180(sp)
  lw t0, 176(sp)
  lw t1, 180(sp)
  add t0, t0, t1
  sw t0, 184(sp)
  sw a7, 188(sp)
  lw t0, 184(sp)
  lw t1, 188(sp)
  add t0, t0, t1
  sw t0, 192(sp)
  sw t5, 196(sp)
  lw t0, 192(sp)
  lw t1, 196(sp)
  add t0, t0, t1
  sw t0, 200(sp)
  sw t6, 204(sp)
  lw t0, 200(sp)
  lw t1, 204(sp)
  add t0, t0, t1
  sw t0, 208(sp)
  lw t0, 208(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 212(sp)
  sw t4, 216(sp)
  lw t0, 212(sp)
  lw t1, 216(sp)
  add t0, t0, t1
  sw t0, 220(sp)
  sw t2, 224(sp)
  lw t0, 220(sp)
  lw t1, 224(sp)
  add t0, t0, t1
  sw t0, 228(sp)
  lw t0, 8(sp)
  sw t0, 232(sp)
  lw t0, 228(sp)
  lw t1, 232(sp)
  add t0, t0, t1
  sw t0, 236(sp)
  lw t0, 12(sp)
  sw t0, 240(sp)
  lw t0, 236(sp)
  lw t1, 240(sp)
  add t0, t0, t1
  sw t0, 244(sp)
  lw t0, 16(sp)
  sw t0, 248(sp)
  lw t0, 244(sp)
  lw t1, 248(sp)
  add t0, t0, t1
  sw t0, 252(sp)
  lw t0, 20(sp)
  sw t0, 256(sp)
  lw t0, 252(sp)
  lw t1, 256(sp)
  add t0, t0, t1
  sw t0, 260(sp)
  lw t0, 24(sp)
  sw t0, 264(sp)
  lw t0, 260(sp)
  lw t1, 264(sp)
  add t0, t0, t1
  sw t0, 268(sp)
  lw t0, 28(sp)
  sw t0, 272(sp)
  lw t0, 268(sp)
  lw t1, 272(sp)
  add t0, t0, t1
  sw t0, 276(sp)
  lw t0, 32(sp)
  sw t0, 280(sp)
  lw t0, 276(sp)
  lw t1, 280(sp)
  add t0, t0, t1
  sw t0, 284(sp)
  lw t0, 36(sp)
  sw t0, 288(sp)
  lw t0, 284(sp)
  lw t1, 288(sp)
  add t0, t0, t1
  sw t0, 292(sp)
  lw t0, 292(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 296(sp)
  lw t0, 40(sp)
  sw t0, 300(sp)
  lw t0, 296(sp)
  lw t1, 300(sp)
  add t0, t0, t1
  sw t0, 304(sp)
  lw t0, 44(sp)
  sw t0, 308(sp)
  lw t0, 304(sp)
  lw t1, 308(sp)
  add t0, t0, t1
  sw t0, 312(sp)
  lw t0, 48(sp)
  sw t0, 316(sp)
  lw t0, 312(sp)
  lw t1, 316(sp)
  add t0, t0, t1
  sw t0, 320(sp)
  lw t0, 320(sp)
  sw t0, 0(sp)
  lw t0, 4(sp)
  sw t0, 324(sp)
  lw t0, 324(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 328(sp)
  lw t0, 328(sp)
  sw t0, 4(sp)
  j while.cond

while.end:
  lw t0, 0(sp)
  mv t2, t0
  lw t0, 4(sp)
  mv t4, t0
  rem t6, t2, t4
  li t1, 0
  sub t0, t6, t1
  snez t4, t0
  bnez t4, if.then
  j if.else

if.then:
  lw t0, 0(sp)
  mv t4, t0
  li t1, 1
  add t6, t4, t1
  sw t6, 0(sp)
  j if.end

if.else:
  lw t0, 0(sp)
  mv t6, t0
  li t1, 1
  sub t4, t6, t1
  sw t4, 0(sp)
  j if.end

if.end:
  lw t0, 0(sp)
  mv t4, t0
  mv a0, t4

done:
  addi sp, sp, 336
  li a7, 93
  ecall
