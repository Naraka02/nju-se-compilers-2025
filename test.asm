  .text
  .globl main
main:
  addi sp, sp, -480
mainEntry:
  li t0, 0
  sw t0, 0(sp)
  li t0, 5
  sw t0, 4(sp)
  li t0, 0
  sw t0, 8(sp)
  j while.cond

while.cond:
  lw t0, 0(sp)
  sw t0, 12(sp)
  lw t0, 4(sp)
  sw t0, 16(sp)
  lw t0, 12(sp)
  lw t1, 16(sp)
  slt t0, t0, t1
  sw t0, 20(sp)
  lw t0, 20(sp)
  bnez t0, while.body
  j while.end

while.body:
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
  li t0, 10
  sw t0, 56(sp)
  li t0, 10
  sw t0, 60(sp)
  li t0, 10
  sw t0, 64(sp)
  li t0, 10
  sw t0, 68(sp)
  li t0, 10
  sw t0, 72(sp)
  li t0, 10
  sw t0, 76(sp)
  li t0, 10
  sw t0, 80(sp)
  li t0, 10
  sw t0, 84(sp)
  li t0, 10
  sw t0, 88(sp)
  li t0, 10
  sw t0, 92(sp)
  li t0, 10
  sw t0, 96(sp)
  li t0, 10
  sw t0, 100(sp)
  li t0, 10
  sw t0, 104(sp)
  li t0, 10
  sw t0, 108(sp)
  li t0, 10
  sw t0, 112(sp)
  li t0, 10
  sw t0, 116(sp)
  li t0, 10
  sw t0, 120(sp)
  li t0, 10
  sw t0, 124(sp)
  li t0, 10
  sw t0, 128(sp)
  li t0, 10
  sw t0, 132(sp)
  li t0, 10
  sw t0, 136(sp)
  li t0, 10
  sw t0, 140(sp)
  li t0, 10
  sw t0, 144(sp)
  li t0, 10
  sw t0, 148(sp)
  lw t0, 8(sp)
  sw t0, 152(sp)
  lw t0, 24(sp)
  sw t0, 156(sp)
  lw t0, 152(sp)
  lw t1, 156(sp)
  add t0, t0, t1
  sw t0, 160(sp)
  lw t0, 28(sp)
  sw t0, 164(sp)
  lw t0, 160(sp)
  lw t1, 164(sp)
  add t0, t0, t1
  sw t0, 168(sp)
  lw t0, 32(sp)
  sw t0, 172(sp)
  lw t0, 168(sp)
  lw t1, 172(sp)
  add t0, t0, t1
  sw t0, 176(sp)
  lw t0, 36(sp)
  sw t0, 180(sp)
  lw t0, 176(sp)
  lw t1, 180(sp)
  add t0, t0, t1
  sw t0, 184(sp)
  lw t0, 40(sp)
  sw t0, 188(sp)
  lw t0, 184(sp)
  lw t1, 188(sp)
  add t0, t0, t1
  sw t0, 192(sp)
  lw t0, 44(sp)
  sw t0, 196(sp)
  lw t0, 192(sp)
  lw t1, 196(sp)
  add t0, t0, t1
  sw t0, 200(sp)
  lw t0, 48(sp)
  sw t0, 204(sp)
  lw t0, 200(sp)
  lw t1, 204(sp)
  add t0, t0, t1
  sw t0, 208(sp)
  lw t0, 52(sp)
  sw t0, 212(sp)
  lw t0, 208(sp)
  lw t1, 212(sp)
  add t0, t0, t1
  sw t0, 216(sp)
  lw t0, 56(sp)
  sw t0, 220(sp)
  lw t0, 216(sp)
  lw t1, 220(sp)
  add t0, t0, t1
  sw t0, 224(sp)
  lw t0, 224(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 228(sp)
  lw t0, 60(sp)
  sw t0, 232(sp)
  lw t0, 228(sp)
  lw t1, 232(sp)
  add t0, t0, t1
  sw t0, 236(sp)
  lw t0, 64(sp)
  sw t0, 240(sp)
  lw t0, 236(sp)
  lw t1, 240(sp)
  add t0, t0, t1
  sw t0, 244(sp)
  lw t0, 68(sp)
  sw t0, 248(sp)
  lw t0, 244(sp)
  lw t1, 248(sp)
  add t0, t0, t1
  sw t0, 252(sp)
  lw t0, 72(sp)
  sw t0, 256(sp)
  lw t0, 252(sp)
  lw t1, 256(sp)
  add t0, t0, t1
  sw t0, 260(sp)
  lw t0, 76(sp)
  sw t0, 264(sp)
  lw t0, 260(sp)
  lw t1, 264(sp)
  add t0, t0, t1
  sw t0, 268(sp)
  lw t0, 80(sp)
  sw t0, 272(sp)
  lw t0, 268(sp)
  lw t1, 272(sp)
  add t0, t0, t1
  sw t0, 276(sp)
  lw t0, 84(sp)
  sw t0, 280(sp)
  lw t0, 276(sp)
  lw t1, 280(sp)
  add t0, t0, t1
  sw t0, 284(sp)
  lw t0, 88(sp)
  sw t0, 288(sp)
  lw t0, 284(sp)
  lw t1, 288(sp)
  add t0, t0, t1
  sw t0, 292(sp)
  lw t0, 92(sp)
  sw t0, 296(sp)
  lw t0, 292(sp)
  lw t1, 296(sp)
  add t0, t0, t1
  sw t0, 300(sp)
  lw t0, 96(sp)
  sw t0, 304(sp)
  lw t0, 300(sp)
  lw t1, 304(sp)
  add t0, t0, t1
  sw t0, 308(sp)
  lw t0, 308(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 312(sp)
  lw t0, 100(sp)
  sw t0, 316(sp)
  lw t0, 312(sp)
  lw t1, 316(sp)
  add t0, t0, t1
  sw t0, 320(sp)
  lw t0, 104(sp)
  sw t0, 324(sp)
  lw t0, 320(sp)
  lw t1, 324(sp)
  add t0, t0, t1
  sw t0, 328(sp)
  lw t0, 108(sp)
  sw t0, 332(sp)
  lw t0, 328(sp)
  lw t1, 332(sp)
  add t0, t0, t1
  sw t0, 336(sp)
  lw t0, 112(sp)
  sw t0, 340(sp)
  lw t0, 336(sp)
  lw t1, 340(sp)
  add t0, t0, t1
  sw t0, 344(sp)
  lw t0, 116(sp)
  sw t0, 348(sp)
  lw t0, 344(sp)
  lw t1, 348(sp)
  add t0, t0, t1
  sw t0, 352(sp)
  lw t0, 120(sp)
  sw t0, 356(sp)
  lw t0, 352(sp)
  lw t1, 356(sp)
  add t0, t0, t1
  sw t0, 360(sp)
  lw t0, 124(sp)
  sw t0, 364(sp)
  lw t0, 360(sp)
  lw t1, 364(sp)
  add t0, t0, t1
  sw t0, 368(sp)
  lw t0, 128(sp)
  sw t0, 372(sp)
  lw t0, 368(sp)
  lw t1, 372(sp)
  add t0, t0, t1
  sw t0, 376(sp)
  lw t0, 132(sp)
  sw t0, 380(sp)
  lw t0, 376(sp)
  lw t1, 380(sp)
  add t0, t0, t1
  sw t0, 384(sp)
  lw t0, 136(sp)
  sw t0, 388(sp)
  lw t0, 384(sp)
  lw t1, 388(sp)
  add t0, t0, t1
  sw t0, 392(sp)
  lw t0, 392(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 396(sp)
  lw t0, 140(sp)
  sw t0, 400(sp)
  lw t0, 396(sp)
  lw t1, 400(sp)
  add t0, t0, t1
  sw t0, 404(sp)
  lw t0, 144(sp)
  sw t0, 408(sp)
  lw t0, 404(sp)
  lw t1, 408(sp)
  add t0, t0, t1
  sw t0, 412(sp)
  lw t0, 148(sp)
  sw t0, 416(sp)
  lw t0, 412(sp)
  lw t1, 416(sp)
  add t0, t0, t1
  sw t0, 420(sp)
  lw t0, 420(sp)
  sw t0, 8(sp)
  lw t0, 0(sp)
  sw t0, 424(sp)
  lw t0, 424(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 428(sp)
  lw t0, 428(sp)
  sw t0, 0(sp)
  j while.cond

while.end:
  lw t0, 8(sp)
  sw t0, 432(sp)
  lw t0, 0(sp)
  sw t0, 436(sp)
  lw t0, 432(sp)
  lw t1, 436(sp)
  mul t0, t0, t1
  sw t0, 440(sp)
  lw t0, 440(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 444(sp)
  lw t0, 444(sp)
  bnez t0, if.then
  j if.else

if.then:
  lw t0, 8(sp)
  sw t0, 448(sp)
  lw t0, 448(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 452(sp)
  lw t0, 452(sp)
  sw t0, 8(sp)
  j if.end

if.else:
  lw t0, 8(sp)
  sw t0, 456(sp)
  lw t0, 456(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 460(sp)
  lw t0, 460(sp)
  sw t0, 8(sp)
  j if.end

if.end:
  lw t0, 8(sp)
  sw t0, 464(sp)
  lw a0, 464(sp)

done:
  addi sp, sp, 480
  li a7, 93
  ecall
