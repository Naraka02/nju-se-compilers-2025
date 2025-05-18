  .text
  .globl main
main:
  addi sp, sp, -512
mainEntry:
  li t0, 0
  sw t0, 24(sp)
  li t0, 5
  sw t0, 16(sp)
  li t0, 0
  sw t0, 8(sp)
  j while.cond

while.cond:
  lw t0, 24(sp)
  sw t0, 40(sp)
  lw t0, 16(sp)
  sw t0, 36(sp)
  lw t0, 40(sp)
  lw t1, 36(sp)
  blt t0, t1, while.body
  j while.end

while.body:
  li t0, 10
  mv s9, t0
  li t0, 10
  mv s11, t0
  li t0, 10
  mv a1, t0
  li t0, 10
  mv a3, t0
  li t0, 10
  mv a5, t0
  li t0, 10
  mv a7, t0
  li t0, 10
  mv t6, t0
  li t0, 10
  mv s3, t0
  li t0, 10
  mv s1, t0
  li t0, 10
  mv t4, t0
  li t0, 10
  mv s8, t0
  li t0, 10
  mv s6, t0
  li t0, 10
  sw t0, 44(sp)
  li t0, 10
  sw t0, 52(sp)
  li t0, 10
  sw t0, 60(sp)
  li t0, 10
  sw t0, 68(sp)
  li t0, 10
  sw t0, 76(sp)
  li t0, 10
  sw t0, 84(sp)
  li t0, 10
  sw t0, 92(sp)
  li t0, 10
  sw t0, 100(sp)
  li t0, 10
  sw t0, 108(sp)
  li t0, 10
  sw t0, 116(sp)
  li t0, 10
  sw t0, 124(sp)
  li t0, 10
  sw t0, 132(sp)
  li t0, 10
  sw t0, 140(sp)
  li t0, 10
  sw t0, 148(sp)
  li t0, 10
  sw t0, 156(sp)
  li t0, 10
  sw t0, 164(sp)
  li t0, 10
  sw t0, 172(sp)
  li t0, 10
  sw t0, 180(sp)
  li t0, 10
  sw t0, 188(sp)
  li t0, 10
  sw t0, 196(sp)
  lw t0, 8(sp)
  sw t0, 204(sp)
  sw s9, 208(sp)
  lw t0, 204(sp)
  lw t1, 208(sp)
  add t0, t0, t1
  sw t0, 212(sp)
  sw s11, 216(sp)
  lw t0, 212(sp)
  lw t1, 216(sp)
  add t0, t0, t1
  sw t0, 220(sp)
  sw a1, 224(sp)
  lw t0, 220(sp)
  lw t1, 224(sp)
  add t0, t0, t1
  sw t0, 228(sp)
  sw a3, 232(sp)
  lw t0, 228(sp)
  lw t1, 232(sp)
  add t0, t0, t1
  sw t0, 236(sp)
  sw a5, 240(sp)
  lw t0, 236(sp)
  lw t1, 240(sp)
  add t0, t0, t1
  sw t0, 244(sp)
  sw a7, 248(sp)
  lw t0, 244(sp)
  lw t1, 248(sp)
  add t0, t0, t1
  sw t0, 252(sp)
  sw t6, 256(sp)
  lw t0, 252(sp)
  lw t1, 256(sp)
  add t0, t0, t1
  sw t0, 260(sp)
  sw s3, 264(sp)
  lw t0, 260(sp)
  lw t1, 264(sp)
  add t0, t0, t1
  sw t0, 268(sp)
  sw s1, 272(sp)
  lw t0, 268(sp)
  lw t1, 272(sp)
  add t0, t0, t1
  sw t0, 276(sp)
  lw t0, 276(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 284(sp)
  sw t4, 288(sp)
  lw t0, 284(sp)
  lw t1, 288(sp)
  add t0, t0, t1
  sw t0, 292(sp)
  sw s8, 296(sp)
  lw t0, 292(sp)
  lw t1, 296(sp)
  add t0, t0, t1
  sw t0, 300(sp)
  sw s6, 304(sp)
  lw t0, 300(sp)
  lw t1, 304(sp)
  add t0, t0, t1
  sw t0, 308(sp)
  lw t0, 44(sp)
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
  lw t0, 60(sp)
  sw t0, 328(sp)
  lw t0, 324(sp)
  lw t1, 328(sp)
  add t0, t0, t1
  sw t0, 332(sp)
  lw t0, 68(sp)
  sw t0, 336(sp)
  lw t0, 332(sp)
  lw t1, 336(sp)
  add t0, t0, t1
  sw t0, 340(sp)
  lw t0, 76(sp)
  sw t0, 344(sp)
  lw t0, 340(sp)
  lw t1, 344(sp)
  add t0, t0, t1
  sw t0, 348(sp)
  lw t0, 84(sp)
  sw t0, 352(sp)
  lw t0, 348(sp)
  lw t1, 352(sp)
  add t0, t0, t1
  sw t0, 356(sp)
  lw t0, 92(sp)
  sw t0, 360(sp)
  lw t0, 356(sp)
  lw t1, 360(sp)
  add t0, t0, t1
  sw t0, 364(sp)
  lw t0, 364(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 372(sp)
  lw t0, 100(sp)
  sw t0, 376(sp)
  lw t0, 372(sp)
  lw t1, 376(sp)
  add t0, t0, t1
  sw t0, 380(sp)
  lw t0, 108(sp)
  sw t0, 384(sp)
  lw t0, 380(sp)
  lw t1, 384(sp)
  add t0, t0, t1
  sw t0, 388(sp)
  lw t0, 116(sp)
  sw t0, 392(sp)
  lw t0, 388(sp)
  lw t1, 392(sp)
  add t0, t0, t1
  sw t0, 396(sp)
  lw t0, 124(sp)
  sw t0, 400(sp)
  lw t0, 396(sp)
  lw t1, 400(sp)
  add t0, t0, t1
  sw t0, 404(sp)
  lw t0, 132(sp)
  sw t0, 408(sp)
  lw t0, 404(sp)
  lw t1, 408(sp)
  add t0, t0, t1
  sw t0, 412(sp)
  lw t0, 140(sp)
  sw t0, 416(sp)
  lw t0, 412(sp)
  lw t1, 416(sp)
  add t0, t0, t1
  sw t0, 420(sp)
  lw t0, 148(sp)
  sw t0, 424(sp)
  lw t0, 420(sp)
  lw t1, 424(sp)
  add t0, t0, t1
  sw t0, 428(sp)
  lw t0, 156(sp)
  sw t0, 432(sp)
  lw t0, 428(sp)
  lw t1, 432(sp)
  add t0, t0, t1
  sw t0, 436(sp)
  lw t0, 164(sp)
  sw t0, 440(sp)
  lw t0, 436(sp)
  lw t1, 440(sp)
  add t0, t0, t1
  sw t0, 444(sp)
  lw t0, 172(sp)
  sw t0, 448(sp)
  lw t0, 444(sp)
  lw t1, 448(sp)
  add t0, t0, t1
  sw t0, 452(sp)
  lw t0, 452(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 460(sp)
  lw t0, 180(sp)
  sw t0, 464(sp)
  lw t0, 460(sp)
  lw t1, 464(sp)
  add t0, t0, t1
  sw t0, 468(sp)
  lw t0, 188(sp)
  sw t0, 472(sp)
  lw t0, 468(sp)
  lw t1, 472(sp)
  add t0, t0, t1
  sw t0, 476(sp)
  lw t0, 196(sp)
  sw t0, 480(sp)
  lw t0, 476(sp)
  lw t1, 480(sp)
  add t0, t0, t1
  sw t0, 484(sp)
  lw t0, 484(sp)
  sw t0, 8(sp)
  lw t0, 24(sp)
  sw t0, 492(sp)
  lw t0, 492(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 496(sp)
  lw t0, 496(sp)
  sw t0, 24(sp)
  j while.cond

while.end:
  lw t0, 8(sp)
  mv s5, t0
  mv a0, s5

  addi sp, sp, 512
  li a7, 93
  ecall
