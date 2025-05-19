  .text
  .globl main
main:
  addi sp, sp, -384
mainEntry:
  li t0, 1
  sw t0, 0(sp)
  li t0, 2
  sw t0, 4(sp)
  li t0, 3
  sw t0, 8(sp)
  li t0, 4
  sw t0, 12(sp)
  li t0, 5
  sw t0, 16(sp)
  li t0, 6
  sw t0, 20(sp)
  li t0, 7
  sw t0, 24(sp)
  li t0, 8
  sw t0, 28(sp)
  li t0, 9
  sw t0, 32(sp)
  li t0, 10
  sw t0, 36(sp)
  li t0, 11
  sw t0, 40(sp)
  li t0, 12
  sw t0, 44(sp)
  li t0, 13
  sw t0, 48(sp)
  li t0, 14
  sw t0, 52(sp)
  li t0, 15
  sw t0, 56(sp)
  li t0, 16
  sw t0, 60(sp)
  li t0, 17
  sw t0, 64(sp)
  li t0, 18
  sw t0, 68(sp)
  li t0, 19
  sw t0, 72(sp)
  li t0, 20
  sw t0, 76(sp)
  li t0, 21
  sw t0, 80(sp)
  li t0, 22
  sw t0, 84(sp)
  li t0, 23
  sw t0, 88(sp)
  li t0, 24
  sw t0, 92(sp)
  li t0, 25
  sw t0, 96(sp)
  li t0, 26
  sw t0, 100(sp)
  li t0, 0
  sw t0, 108(sp)
  j while.cond

while.cond:
  lw t0, 108(sp)
  sw t0, 112(sp)
  lw t0, 112(sp)
  li t1, 8
  slt t0, t0, t1
  sw t0, 116(sp)
  lw t2, 116(sp)
  bnez t2, while.body
  j while.end

while.body:
  lw t0, 0(sp)
  sw t0, 120(sp)
  lw t0, 4(sp)
  sw t0, 124(sp)
  lw t0, 120(sp)
  lw t1, 124(sp)
  mul t5, t0, t1
  sw t5, 128(sp)
  lw t0, 8(sp)
  sw t0, 132(sp)
  lw t0, 12(sp)
  sw t0, 136(sp)
  lw t0, 132(sp)
  lw t1, 136(sp)
  rem t5, t0, t1
  sw t5, 140(sp)
  lw t0, 128(sp)
  lw t1, 140(sp)
  add t5, t0, t1
  sw t5, 144(sp)
  lw t0, 16(sp)
  sw t0, 148(sp)
  lw t0, 20(sp)
  sw t0, 152(sp)
  lw t0, 148(sp)
  lw t1, 152(sp)
  div t5, t0, t1
  sw t5, 156(sp)
  lw t0, 144(sp)
  lw t1, 156(sp)
  sub t5, t0, t1
  sw t5, 160(sp)
  lw t0, 160(sp)
  sw t0, 104(sp)
  lw t0, 104(sp)
  sw t0, 164(sp)
  lw t0, 164(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 168(sp)
  lw t2, 168(sp)
  bnez t2, if.then
  j if.else38

if.then:
  lw t0, 104(sp)
  sw t0, 172(sp)
  lw t0, 24(sp)
  sw t0, 176(sp)
  lw t0, 28(sp)
  sw t0, 180(sp)
  lw t0, 176(sp)
  lw t1, 180(sp)
  add t5, t0, t1
  sw t5, 184(sp)
  lw t0, 172(sp)
  lw t1, 184(sp)
  mul t5, t0, t1
  sw t5, 188(sp)
  lw t0, 32(sp)
  sw t0, 192(sp)
  lw t0, 188(sp)
  lw t1, 192(sp)
  div t5, t0, t1
  sw t5, 196(sp)
  lw t0, 196(sp)
  sw t0, 104(sp)
  lw t0, 104(sp)
  sw t0, 200(sp)
  lw t0, 200(sp)
  li t1, 100
  slt t0, t0, t1
  sw t0, 204(sp)
  lw t2, 204(sp)
  bnez t2, if.then18
  j if.else

if.then18:
  lw t0, 36(sp)
  sw t0, 208(sp)
  lw t0, 40(sp)
  sw t0, 212(sp)
  lw t0, 44(sp)
  sw t0, 216(sp)
  lw t0, 212(sp)
  lw t1, 216(sp)
  mul t5, t0, t1
  sw t5, 220(sp)
  lw t0, 48(sp)
  sw t0, 224(sp)
  lw t0, 220(sp)
  lw t1, 224(sp)
  rem t5, t0, t1
  sw t5, 228(sp)
  lw t0, 208(sp)
  lw t1, 228(sp)
  add t5, t0, t1
  sw t5, 232(sp)
  lw t0, 232(sp)
  sw t0, 36(sp)
  j if.end37

if.else:
  lw t0, 52(sp)
  sw t0, 236(sp)
  lw t0, 56(sp)
  sw t0, 240(sp)
  lw t0, 60(sp)
  sw t0, 244(sp)
  lw t0, 240(sp)
  lw t1, 244(sp)
  mul t5, t0, t1
  sw t5, 248(sp)
  lw t0, 64(sp)
  sw t0, 252(sp)
  lw t0, 248(sp)
  lw t1, 252(sp)
  div t5, t0, t1
  sw t5, 256(sp)
  lw t0, 236(sp)
  lw t1, 256(sp)
  sub t5, t0, t1
  sw t5, 260(sp)
  lw t0, 260(sp)
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 264(sp)
  lw t0, 264(sp)
  li t1, 0
  slt t0, t0, t1
  sw t0, 268(sp)
  lw t2, 268(sp)
  bnez t2, if.then35
  j if.else36

if.then35:
  j while.end

if.else36:
  j if.end

if.end:
  j if.end37

if.end37:
  j if.end51

if.else38:
  lw t0, 68(sp)
  sw t0, 272(sp)
  lw t0, 72(sp)
  sw t0, 276(sp)
  lw t0, 76(sp)
  sw t0, 280(sp)
  lw t0, 276(sp)
  lw t1, 280(sp)
  sub t5, t0, t1
  sw t5, 284(sp)
  lw t0, 80(sp)
  sw t0, 288(sp)
  lw t0, 284(sp)
  lw t1, 288(sp)
  mul t5, t0, t1
  sw t5, 292(sp)
  lw t0, 272(sp)
  lw t1, 292(sp)
  add t5, t0, t1
  sw t5, 296(sp)
  lw t0, 296(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 300(sp)
  lw t0, 300(sp)
  li t1, 200
  slt t0, t1, t0
  sw t0, 304(sp)
  lw t2, 304(sp)
  bnez t2, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 88(sp)
  sw t0, 308(sp)
  lw t0, 92(sp)
  sw t0, 312(sp)
  lw t0, 308(sp)
  lw t1, 312(sp)
  mul t5, t0, t1
  sw t5, 316(sp)
  lw t0, 96(sp)
  sw t0, 320(sp)
  lw t0, 316(sp)
  lw t1, 320(sp)
  rem t5, t0, t1
  sw t5, 324(sp)
  lw t0, 100(sp)
  sw t0, 328(sp)
  lw t0, 324(sp)
  lw t1, 328(sp)
  add t5, t0, t1
  sw t5, 332(sp)
  lw t0, 332(sp)
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 336(sp)
  lw t0, 336(sp)
  li t1, 2
  div t5, t0, t1
  sw t5, 340(sp)
  lw t0, 108(sp)
  sw t0, 344(sp)
  lw t0, 344(sp)
  li t1, 3
  rem t5, t0, t1
  sw t5, 348(sp)
  lw t0, 340(sp)
  lw t1, 348(sp)
  mul t5, t0, t1
  sw t5, 352(sp)
  lw t0, 352(sp)
  sw t0, 100(sp)
  lw t0, 108(sp)
  sw t0, 356(sp)
  lw t0, 356(sp)
  li t1, 1
  add t5, t0, t1
  sw t5, 360(sp)
  lw t0, 360(sp)
  sw t0, 108(sp)
  j while.cond

while.end:
  lw t0, 104(sp)
  sw t0, 364(sp)
  lw t0, 100(sp)
  sw t0, 368(sp)
  lw t0, 364(sp)
  lw t1, 368(sp)
  add t5, t0, t1
  sw t5, 372(sp)
  lw a0, 372(sp)

done:
  addi sp, sp, 384
  li a7, 93
  ecall
