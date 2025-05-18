  .text
  .globl main
main:
  addi sp, sp, -416
mainEntry:
  li t0, 0
  sw t0, 0(sp)
  li t0, 2
  sw t0, 4(sp)
  li t0, 50
  sw t0, 8(sp)
  li t0, 0
  sw t0, 12(sp)
  li t0, 0
  sw t0, 16(sp)
  li t0, 1
  sw t0, 20(sp)
  li t0, 1
  sw t0, 28(sp)
  li t0, 0
  sw t0, 32(sp)
  li t0, 1
  sw t0, 36(sp)
  li t0, 5
  sw t0, 40(sp)
  li t0, 1
  sw t0, 44(sp)
  j while.cond

while.cond:
  lw t0, 4(sp)
  sw t0, 48(sp)
  lw t0, 8(sp)
  sw t0, 52(sp)
  lw t0, 48(sp)
  lw t1, 52(sp)
  slt t0, t0, t1
  sw t0, 56(sp)
  slt t0, t1, t0
  seqz t0, t0
  sw t0, 56(sp)
  lw t0, 56(sp)
  bnez t0, while.body
  j while.end30

while.body:
  li t0, 1
  sw t0, 60(sp)
  li t0, 2
  sw t0, 64(sp)
  j while.cond2

while.cond2:
  lw t0, 64(sp)
  sw t0, 68(sp)
  lw t0, 64(sp)
  sw t0, 72(sp)
  lw t0, 68(sp)
  lw t1, 72(sp)
  mul t0, t0, t1
  sw t0, 76(sp)
  lw t0, 4(sp)
  sw t0, 80(sp)
  lw t0, 76(sp)
  lw t1, 80(sp)
  slt t0, t1, t0
  seqz t0, t0
  sw t0, 84(sp)
  lw t0, 84(sp)
  bnez t0, while.body7
  j while.end

while.body7:
  lw t0, 4(sp)
  sw t0, 88(sp)
  lw t0, 64(sp)
  sw t0, 92(sp)
  lw t0, 88(sp)
  lw t1, 92(sp)
  rem t0, t0, t1
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 100(sp)
  lw t0, 100(sp)
  bnez t0, if.then
  j if.else

if.then:
  li t0, 0
  sw t0, 60(sp)
  j while.end

if.else:
  j if.end

if.end:
  lw t0, 64(sp)
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 108(sp)
  lw t0, 108(sp)
  sw t0, 64(sp)
  j while.cond2

while.end:
  lw t0, 60(sp)
  sw t0, 112(sp)
  lw t0, 112(sp)
  li t1, 1
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 116(sp)
  lw t0, 116(sp)
  bnez t0, if.then14
  j if.else25

if.then14:
  lw t0, 12(sp)
  sw t0, 120(sp)
  lw t0, 4(sp)
  sw t0, 124(sp)
  lw t0, 120(sp)
  lw t1, 124(sp)
  add t0, t0, t1
  sw t0, 128(sp)
  lw t0, 128(sp)
  sw t0, 12(sp)
  lw t0, 4(sp)
  sw t0, 132(sp)
  lw t0, 132(sp)
  li t1, 10
  slt t0, t1, t0
  sw t0, 136(sp)
  lw t0, 136(sp)
  bnez t0, if.then20
  j if.else23

if.then20:
  lw t0, 0(sp)
  sw t0, 140(sp)
  lw t0, 140(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 144(sp)
  lw t0, 144(sp)
  sw t0, 0(sp)
  j if.end24

if.else23:
  j if.end24

if.end24:
  j if.end27

if.else25:
  lw t0, 0(sp)
  sw t0, 148(sp)
  lw t0, 148(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 152(sp)
  lw t0, 152(sp)
  sw t0, 0(sp)
  j if.end27

if.end27:
  lw t0, 4(sp)
  sw t0, 156(sp)
  lw t0, 156(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 160(sp)
  lw t0, 160(sp)
  sw t0, 4(sp)
  j while.cond

while.end30:
  j while.cond31

while.cond31:
  lw t0, 28(sp)
  sw t0, 164(sp)
  lw t0, 164(sp)
  li t1, 15
  slt t0, t0, t1
  sw t0, 168(sp)
  slt t0, t1, t0
  seqz t0, t0
  sw t0, 168(sp)
  lw t0, 168(sp)
  bnez t0, while.body34
  j while.end54

while.body34:
  lw t0, 16(sp)
  sw t0, 172(sp)
  lw t0, 172(sp)
  li t1, 2
  rem t0, t0, t1
  sw t0, 176(sp)
  lw t0, 176(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 180(sp)
  lw t0, 180(sp)
  bnez t0, if.then38
  j if.else42

if.then38:
  lw t0, 32(sp)
  sw t0, 184(sp)
  lw t0, 16(sp)
  sw t0, 188(sp)
  lw t0, 184(sp)
  lw t1, 188(sp)
  add t0, t0, t1
  sw t0, 192(sp)
  lw t0, 192(sp)
  sw t0, 32(sp)
  j if.end46

if.else42:
  lw t0, 32(sp)
  sw t0, 196(sp)
  lw t0, 16(sp)
  sw t0, 200(sp)
  lw t0, 200(sp)
  li t1, 2
  div t0, t0, t1
  sw t0, 204(sp)
  lw t0, 196(sp)
  lw t1, 204(sp)
  sub t0, t0, t1
  sw t0, 208(sp)
  lw t0, 208(sp)
  sw t0, 32(sp)
  j if.end46

if.end46:
  lw t0, 16(sp)
  sw t0, 212(sp)
  lw t0, 20(sp)
  sw t0, 216(sp)
  lw t0, 212(sp)
  lw t1, 216(sp)
  add t0, t0, t1
  sw t0, 220(sp)
  lw t0, 220(sp)
  sw t0, 24(sp)
  lw t0, 20(sp)
  sw t0, 224(sp)
  lw t0, 224(sp)
  sw t0, 16(sp)
  lw t0, 24(sp)
  sw t0, 228(sp)
  lw t0, 228(sp)
  sw t0, 20(sp)
  lw t0, 28(sp)
  sw t0, 232(sp)
  lw t0, 232(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 236(sp)
  lw t0, 236(sp)
  sw t0, 28(sp)
  j while.cond31

while.end54:
  j while.cond55

while.cond55:
  lw t0, 44(sp)
  sw t0, 240(sp)
  lw t0, 40(sp)
  sw t0, 244(sp)
  lw t0, 240(sp)
  lw t1, 244(sp)
  slt t0, t1, t0
  seqz t0, t0
  sw t0, 248(sp)
  lw t0, 248(sp)
  bnez t0, while.body59
  j while.end73

while.body59:
  lw t0, 36(sp)
  sw t0, 252(sp)
  lw t0, 44(sp)
  sw t0, 256(sp)
  lw t0, 252(sp)
  lw t1, 256(sp)
  mul t0, t0, t1
  sw t0, 260(sp)
  lw t0, 260(sp)
  sw t0, 36(sp)
  lw t0, 44(sp)
  sw t0, 264(sp)
  lw t0, 264(sp)
  li t1, 2
  rem t0, t0, t1
  sw t0, 268(sp)
  lw t0, 268(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 272(sp)
  lw t0, 272(sp)
  bnez t0, if.then66
  j if.else69

if.then66:
  lw t0, 44(sp)
  sw t0, 276(sp)
  lw t0, 276(sp)
  li t1, 2
  add t0, t0, t1
  sw t0, 280(sp)
  lw t0, 280(sp)
  sw t0, 44(sp)
  j if.end72

if.else69:
  lw t0, 44(sp)
  sw t0, 284(sp)
  lw t0, 284(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 288(sp)
  lw t0, 288(sp)
  sw t0, 44(sp)
  j if.end72

if.end72:
  j while.cond55

while.end73:
  li t0, 0
  sw t0, 292(sp)
  lw t0, 12(sp)
  sw t0, 296(sp)
  lw t0, 32(sp)
  sw t0, 300(sp)
  lw t0, 296(sp)
  lw t1, 300(sp)
  slt t0, t1, t0
  sw t0, 304(sp)
  lw t0, 304(sp)
  bnez t0, if.then77
  j if.else81

if.then77:
  lw t0, 36(sp)
  sw t0, 308(sp)
  lw t0, 0(sp)
  sw t0, 312(sp)
  lw t0, 308(sp)
  lw t1, 312(sp)
  sub t0, t0, t1
  sw t0, 316(sp)
  lw t0, 316(sp)
  sw t0, 292(sp)
  j if.end93

if.else81:
  lw t0, 12(sp)
  sw t0, 320(sp)
  lw t0, 32(sp)
  sw t0, 324(sp)
  lw t0, 320(sp)
  lw t1, 324(sp)
  slt t0, t0, t1
  sw t0, 328(sp)
  slt t0, t1, t0
  seqz t0, t0
  sw t0, 328(sp)
  lw t0, 328(sp)
  bnez t0, if.then85
  j if.else89

if.then85:
  lw t0, 36(sp)
  sw t0, 332(sp)
  lw t0, 0(sp)
  sw t0, 336(sp)
  lw t0, 332(sp)
  lw t1, 336(sp)
  add t0, t0, t1
  sw t0, 340(sp)
  lw t0, 340(sp)
  sw t0, 292(sp)
  j if.end92

if.else89:
  lw t0, 0(sp)
  sw t0, 344(sp)
  lw t0, 344(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 348(sp)
  lw t0, 348(sp)
  sw t0, 292(sp)
  j if.end92

if.end92:
  j if.end93

if.end93:
  j while.cond94

while.cond94:
  lw t0, 292(sp)
  sw t0, 352(sp)
  lw t0, 352(sp)
  li t1, 0
  slt t0, t1, t0
  sw t0, 356(sp)
  lw t0, 356(sp)
  bnez t0, while.body97
  j while.end116

while.body97:
  lw t0, 292(sp)
  sw t0, 360(sp)
  lw t0, 360(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 364(sp)
  lw t0, 364(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 368(sp)
  lw t0, 368(sp)
  bnez t0, if.then101
  j if.else104

if.then101:
  lw t0, 292(sp)
  sw t0, 372(sp)
  lw t0, 372(sp)
  li t1, 2
  div t0, t0, t1
  sw t0, 376(sp)
  lw t0, 376(sp)
  sw t0, 292(sp)
  j if.end115

if.else104:
  lw t0, 292(sp)
  sw t0, 380(sp)
  lw t0, 380(sp)
  li t1, 4
  rem t0, t0, t1
  sw t0, 384(sp)
  lw t0, 384(sp)
  li t1, 1
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 388(sp)
  lw t0, 388(sp)
  bnez t0, if.then108
  j if.else111

if.then108:
  lw t0, 292(sp)
  sw t0, 392(sp)
  lw t0, 392(sp)
  li t1, 5
  sub t0, t0, t1
  sw t0, 396(sp)
  lw t0, 396(sp)
  sw t0, 292(sp)
  j if.end114

if.else111:
  lw t0, 292(sp)
  sw t0, 400(sp)
  lw t0, 400(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 404(sp)
  lw t0, 404(sp)
  sw t0, 292(sp)
  j if.end114

if.end114:
  j if.end115

if.end115:
  j while.cond94

while.end116:
  lw t0, 292(sp)
  sw t0, 408(sp)
  lw a0, 408(sp)

done:
  addi sp, sp, 416
  li a7, 93
  ecall
