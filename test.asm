  .text
  .globl main
main:
  addi sp, sp, -336
mainEntry:
  li t0, 0
  sw t0, 4(sp)
  li t4, 5
  li t0, 0
  sw t0, 0(sp)
  j while.cond

while.cond:
  lw s1, 4(sp)
  mv s2, t4
  slt s3, s1, s2
  bnez s3, while.body
  j while.end

while.body:
  li s4, 10
  li s5, 10
  li s6, 10
  li s7, 10
  li s8, 10
  li s9, 10
  li s10, 10
  li s11, 10
  li a0, 10
  li a1, 10
  li a2, 10
  li a3, 10
  li a4, 10
  li a5, 10
  li a6, 10
  li a7, 10
  li t5, 10
  li t6, 10
  li t2, 10
  li s0, 10
  li t3, 10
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
  sw s4, 56(sp)
  lw t0, 52(sp)
  lw t1, 56(sp)
  add t0, t0, t1
  sw t0, 60(sp)
  sw s5, 64(sp)
  lw t0, 60(sp)
  lw t1, 64(sp)
  add t0, t0, t1
  sw t0, 68(sp)
  sw s6, 72(sp)
  lw t0, 68(sp)
  lw t1, 72(sp)
  add t0, t0, t1
  sw t0, 76(sp)
  sw s7, 80(sp)
  lw t0, 76(sp)
  lw t1, 80(sp)
  add t0, t0, t1
  sw t0, 84(sp)
  sw s8, 88(sp)
  lw t0, 84(sp)
  lw t1, 88(sp)
  add t0, t0, t1
  sw t0, 92(sp)
  sw s9, 96(sp)
  lw t0, 92(sp)
  lw t1, 96(sp)
  add t0, t0, t1
  sw t0, 100(sp)
  sw s10, 104(sp)
  lw t0, 100(sp)
  lw t1, 104(sp)
  add t0, t0, t1
  sw t0, 108(sp)
  sw s11, 112(sp)
  lw t0, 108(sp)
  lw t1, 112(sp)
  add t0, t0, t1
  sw t0, 116(sp)
  sw a0, 120(sp)
  lw t0, 116(sp)
  lw t1, 120(sp)
  add t0, t0, t1
  sw t0, 124(sp)
  lw t0, 124(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 128(sp)
  sw a1, 132(sp)
  lw t0, 128(sp)
  lw t1, 132(sp)
  add t0, t0, t1
  sw t0, 136(sp)
  sw a2, 140(sp)
  lw t0, 136(sp)
  lw t1, 140(sp)
  add t0, t0, t1
  sw t0, 144(sp)
  sw a3, 148(sp)
  lw t0, 144(sp)
  lw t1, 148(sp)
  add t0, t0, t1
  sw t0, 152(sp)
  sw a4, 156(sp)
  lw t0, 152(sp)
  lw t1, 156(sp)
  add t0, t0, t1
  sw t0, 160(sp)
  sw a5, 164(sp)
  lw t0, 160(sp)
  lw t1, 164(sp)
  add t0, t0, t1
  sw t0, 168(sp)
  sw a6, 172(sp)
  lw t0, 168(sp)
  lw t1, 172(sp)
  add t0, t0, t1
  sw t0, 176(sp)
  sw a7, 180(sp)
  lw t0, 176(sp)
  lw t1, 180(sp)
  add t0, t0, t1
  sw t0, 184(sp)
  sw t5, 188(sp)
  lw t0, 184(sp)
  lw t1, 188(sp)
  add t0, t0, t1
  sw t0, 192(sp)
  sw t6, 196(sp)
  lw t0, 192(sp)
  lw t1, 196(sp)
  add t0, t0, t1
  sw t0, 200(sp)
  sw t2, 204(sp)
  lw t0, 200(sp)
  lw t1, 204(sp)
  add t0, t0, t1
  sw t0, 208(sp)
  lw t0, 208(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 212(sp)
  sw s0, 216(sp)
  lw t0, 212(sp)
  lw t1, 216(sp)
  add t0, t0, t1
  sw t0, 220(sp)
  sw t3, 224(sp)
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
  lw t3, 0(sp)
  lw s0, 4(sp)
  rem t2, t3, s0
  li t1, 0
  sub t0, t2, t1
  snez s0, t0
  bnez s0, if.then
  j if.else

if.then:
  lw s0, 0(sp)
  li t1, 1
  add t2, s0, t1
  sw t2, 0(sp)
  j if.end

if.else:
  lw t2, 0(sp)
  li t1, 1
  sub s0, t2, t1
  sw s0, 0(sp)
  j if.end

if.end:
  lw s0, 0(sp)
  mv a0, s0
  j done

done:
  addi sp, sp, 336
  li a7, 93
  ecall
