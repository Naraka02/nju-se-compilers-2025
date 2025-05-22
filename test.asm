  .text
  .globl main
main:
  addi sp, sp, -336
mainEntry:
  li t0, 0
  sw t0, 4(sp)
  li t0, 5
  mv t4, t0
  li t0, 0
  sw t0, 0(sp)
  j while.cond

while.cond:
  lw t0, 4(sp)
  mv s1, t0
  mv s2, t4
  slt s3, s1, s2
  bnez s3, while.body
  j while.end

while.body:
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
  mv s0, t0
  li t0, 10
  mv t3, t0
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
  lw 56(sp), t0
  lw 60(sp), s4
  lw t0, 56(sp)
  lw t1, 60(sp)
  add t2, t0, t1
  sw t2, 64(sp)
  lw 68(sp), s5
  lw t0, 64(sp)
  lw t1, 68(sp)
  add t2, t0, t1
  sw t2, 72(sp)
  lw 76(sp), s6
  lw t0, 72(sp)
  lw t1, 76(sp)
  add t2, t0, t1
  sw t2, 80(sp)
  lw 84(sp), s7
  lw t0, 80(sp)
  lw t1, 84(sp)
  add t2, t0, t1
  sw t2, 88(sp)
  lw 92(sp), s8
  lw t0, 88(sp)
  lw t1, 92(sp)
  add t2, t0, t1
  sw t2, 96(sp)
  lw 100(sp), s9
  lw t0, 96(sp)
  lw t1, 100(sp)
  add t2, t0, t1
  sw t2, 104(sp)
  lw 108(sp), s10
  lw t0, 104(sp)
  lw t1, 108(sp)
  add t2, t0, t1
  sw t2, 112(sp)
  lw 116(sp), s11
  lw t0, 112(sp)
  lw t1, 116(sp)
  add t2, t0, t1
  sw t2, 120(sp)
  lw 124(sp), a0
  lw t0, 120(sp)
  lw t1, 124(sp)
  add t2, t0, t1
  sw t2, 128(sp)
  lw t0, 128(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  lw 132(sp), t0
  lw 136(sp), a1
  lw t0, 132(sp)
  lw t1, 136(sp)
  add t2, t0, t1
  sw t2, 140(sp)
  lw 144(sp), a2
  lw t0, 140(sp)
  lw t1, 144(sp)
  add t2, t0, t1
  sw t2, 148(sp)
  lw 152(sp), a3
  lw t0, 148(sp)
  lw t1, 152(sp)
  add t2, t0, t1
  sw t2, 156(sp)
  lw 160(sp), a4
  lw t0, 156(sp)
  lw t1, 160(sp)
  add t2, t0, t1
  sw t2, 164(sp)
  lw 168(sp), a5
  lw t0, 164(sp)
  lw t1, 168(sp)
  add t2, t0, t1
  sw t2, 172(sp)
  lw 176(sp), a6
  lw t0, 172(sp)
  lw t1, 176(sp)
  add t2, t0, t1
  sw t2, 180(sp)
  lw 184(sp), a7
  lw t0, 180(sp)
  lw t1, 184(sp)
  add t2, t0, t1
  sw t2, 188(sp)
  lw 192(sp), t5
  lw t0, 188(sp)
  lw t1, 192(sp)
  add t2, t0, t1
  sw t2, 196(sp)
  lw 200(sp), t6
  lw t0, 196(sp)
  lw t1, 200(sp)
  add t2, t0, t1
  sw t2, 204(sp)
  lw 208(sp), s0
  lw t0, 204(sp)
  lw t1, 208(sp)
  add t2, t0, t1
  sw t2, 212(sp)
  lw t0, 212(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  lw 216(sp), t0
  lw 220(sp), t3
  lw t0, 216(sp)
  lw t1, 220(sp)
  add t2, t0, t1
  sw t2, 224(sp)
  lw t0, 8(sp)
  lw 228(sp), t0
  lw t0, 224(sp)
  lw t1, 228(sp)
  add t2, t0, t1
  sw t2, 232(sp)
  lw t0, 12(sp)
  lw 236(sp), t0
  lw t0, 232(sp)
  lw t1, 236(sp)
  add t2, t0, t1
  sw t2, 240(sp)
  lw t0, 16(sp)
  lw 244(sp), t0
  lw t0, 240(sp)
  lw t1, 244(sp)
  add t2, t0, t1
  sw t2, 248(sp)
  lw t0, 20(sp)
  lw 252(sp), t0
  lw t0, 248(sp)
  lw t1, 252(sp)
  add t2, t0, t1
  sw t2, 256(sp)
  lw t0, 24(sp)
  lw 260(sp), t0
  lw t0, 256(sp)
  lw t1, 260(sp)
  add t2, t0, t1
  sw t2, 264(sp)
  lw t0, 28(sp)
  lw 268(sp), t0
  lw t0, 264(sp)
  lw t1, 268(sp)
  add t2, t0, t1
  sw t2, 272(sp)
  lw t0, 32(sp)
  lw 276(sp), t0
  lw t0, 272(sp)
  lw t1, 276(sp)
  add t2, t0, t1
  sw t2, 280(sp)
  lw t0, 36(sp)
  lw 284(sp), t0
  lw t0, 280(sp)
  lw t1, 284(sp)
  add t2, t0, t1
  sw t2, 288(sp)
  lw t0, 40(sp)
  lw 292(sp), t0
  lw t0, 288(sp)
  lw t1, 292(sp)
  add t2, t0, t1
  sw t2, 296(sp)
  lw t0, 296(sp)
  sw t0, 0(sp)
  lw t0, 0(sp)
  lw 300(sp), t0
  lw t0, 44(sp)
  lw 304(sp), t0
  lw t0, 300(sp)
  lw t1, 304(sp)
  add t2, t0, t1
  sw t2, 308(sp)
  lw t0, 48(sp)
  lw 312(sp), t0
  lw t0, 308(sp)
  lw t1, 312(sp)
  add t2, t0, t1
  sw t2, 316(sp)
  lw t0, 52(sp)
  lw 320(sp), t0
  lw t0, 316(sp)
  lw t1, 320(sp)
  add t2, t0, t1
  sw t2, 324(sp)
  lw t0, 324(sp)
  sw t0, 0(sp)
  lw t0, 4(sp)
  lw 328(sp), t0
  lw t0, 328(sp)
  li t1, 1
  add t2, t0, t1
  sw t2, 332(sp)
  lw t0, 332(sp)
  sw t0, 4(sp)
  j while.cond

while.end:
  lw t0, 0(sp)
  mv t3, t0
  lw t0, 4(sp)
  mv s0, t0
  rem t6, t3, s0
  li t1, 0
  sub t0, t6, t1
  snez s0, t0
  bnez s0, if.then
  j if.else

if.then:
  lw t0, 0(sp)
  mv s0, t0
  li t1, 1
  add t6, s0, t1
  sw t6, 0(sp)
  j if.end

if.else:
  lw t0, 0(sp)
  mv t6, t0
  li t1, 1
  sub s0, t6, t1
  sw s0, 0(sp)
  j if.end

if.end:
  lw t0, 0(sp)
  mv s0, t0
  mv a0, s0
  j done

done:
  addi sp, sp, 336
  li a7, 93
  ecall
