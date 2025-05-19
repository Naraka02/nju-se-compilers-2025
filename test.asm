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
  li t0, 10
  sw t0, 52(sp)
  lw t0, 0(sp)
  sw t0, 56(sp)
  sw s4, 60(sp)
  lw t0, 56(sp)
  lw t1, 60(sp)
  add t0, t0, t1
  sw t0, 64(sp)
  sw s5, 68(sp)
  lw t0, 64(sp)
  lw t1, 68(sp)
  add t0, t0, t1
  sw t0, 72(sp)
  sw s6, 76(sp)
  lw t0, 72(sp)
  lw t1, 76(sp)
  add t0, t0, t1
  sw t0, 80(sp)
  sw s7, 84(sp)
  lw t0, 80(sp)
  lw t1, 84(sp)
  add t0, t0, t1
  sw t0, 88(sp)
  sw s8, 92(sp)
  lw t0, 88(sp)
  lw t1, 92(sp)
  add t0, t0, t1
  sw t0, 96(sp)
  sw s9, 100(sp)
  lw t0, 96(sp)
  lw t1, 100(sp)
  add t0, t0, t1
  sw t0, 104(sp)
  sw s10, 108(sp)
  lw t0, 104(sp)
  lw t1, 108(sp)
  add t0, t0, t1
  sw t0, 112(sp)
  sw s11, 116(sp)
  lw t0, 112(sp)
  lw t1, 116(sp)
  add t0, t0, t1
  sw t0, 120(sp)
  sw a0, 124(sp)
  lw t0, 120(sp)
  lw t1, 124(sp)
  add t0, t0, t1
  sw t0, 128(sp)
  lw t0, 128(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 132(sp)
  sw a1, 136(sp)
  lw t0, 132(sp)
  lw t1, 136(sp)
  add t0, t0, t1
  sw t0, 140(sp)
  sw a2, 144(sp)
  lw t0, 140(sp)
  lw t1, 144(sp)
  add t0, t0, t1
  sw t0, 148(sp)
  sw a3, 152(sp)
  lw t0, 148(sp)
  lw t1, 152(sp)
  add t0, t0, t1
  sw t0, 156(sp)
  sw a4, 160(sp)
  lw t0, 156(sp)
  lw t1, 160(sp)
  add t0, t0, t1
  sw t0, 164(sp)
  sw a5, 168(sp)
  lw t0, 164(sp)
  lw t1, 168(sp)
  add t0, t0, t1
  sw t0, 172(sp)
  sw a6, 176(sp)
  lw t0, 172(sp)
  lw t1, 176(sp)
  add t0, t0, t1
  sw t0, 180(sp)
  sw a7, 184(sp)
  lw t0, 180(sp)
  lw t1, 184(sp)
  add t0, t0, t1
  sw t0, 188(sp)
  sw t5, 192(sp)
  lw t0, 188(sp)
  lw t1, 192(sp)
  add t0, t0, t1
  sw t0, 196(sp)
  sw t6, 200(sp)
  lw t0, 196(sp)
  lw t1, 200(sp)
  add t0, t0, t1
  sw t0, 204(sp)
  sw s0, 208(sp)
  lw t0, 204(sp)
  lw t1, 208(sp)
  add t0, t0, t1
  sw t0, 212(sp)
  lw t0, 212(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 216(sp)
  sw t3, 220(sp)
  lw t0, 216(sp)
  lw t1, 220(sp)
  add t0, t0, t1
  sw t0, 224(sp)
  lw t0, 8(sp)
  sw t0, 228(sp)
  lw t0, 224(sp)
  lw t1, 228(sp)
  add t0, t0, t1
  sw t0, 232(sp)
  lw t0, 12(sp)
  sw t0, 236(sp)
  lw t0, 232(sp)
  lw t1, 236(sp)
  add t0, t0, t1
  sw t0, 240(sp)
  lw t0, 16(sp)
  sw t0, 244(sp)
  lw t0, 240(sp)
  lw t1, 244(sp)
  add t0, t0, t1
  sw t0, 248(sp)
  lw t0, 20(sp)
  sw t0, 252(sp)
  lw t0, 248(sp)
  lw t1, 252(sp)
  add t0, t0, t1
  sw t0, 256(sp)
  lw t0, 24(sp)
  sw t0, 260(sp)
  lw t0, 256(sp)
  lw t1, 260(sp)
  add t0, t0, t1
  sw t0, 264(sp)
  lw t0, 28(sp)
  sw t0, 268(sp)
  lw t0, 264(sp)
  lw t1, 268(sp)
  add t0, t0, t1
  sw t0, 272(sp)
  lw t0, 32(sp)
  sw t0, 276(sp)
  lw t0, 272(sp)
  lw t1, 276(sp)
  add t0, t0, t1
  sw t0, 280(sp)
  lw t0, 36(sp)
  sw t0, 284(sp)
  lw t0, 280(sp)
  lw t1, 284(sp)
  add t0, t0, t1
  sw t0, 288(sp)
  lw t0, 40(sp)
  sw t0, 292(sp)
  lw t0, 288(sp)
  lw t1, 292(sp)
  add t0, t0, t1
  sw t0, 296(sp)
  lw t0, 296(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  sw t0, 300(sp)
  lw t0, 44(sp)
  sw t0, 304(sp)
  lw t0, 300(sp)
  lw t1, 304(sp)
  add t0, t0, t1
  sw t0, 308(sp)
  lw t0, 48(sp)
  sw t0, 312(sp)
  lw t0, 308(sp)
  lw t1, 312(sp)
  add t0, t0, t1
  sw t0, 316(sp)
  lw t0, 52(sp)
  sw t0, 320(sp)
  lw t0, 316(sp)
  lw t1, 320(sp)
  add t0, t0, t1
  sw t0, 324(sp)
  lw t0, 324(sp)
  sw t0, 0(sp)
  lw t0, 4(sp)
  sw t0, 328(sp)
  lw t0, 328(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 332(sp)
  lw t0, 332(sp)
  sw t0, 4(sp)
  j while.cond

while.end:
  lw t3, 0(sp)
  lw s0, 4(sp)
  rem t6, t3, s0
  li t1, 0
  sub t0, t6, t1
  snez s0, t0
  bnez s0, if.then
  j if.else

if.then:
  lw s0, 0(sp)
  li t1, 1
  add t6, s0, t1
  sw t6, 0(sp)
  j if.end

if.else:
  lw t6, 0(sp)
  li t1, 1
  sub s0, t6, t1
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
