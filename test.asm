  .data
x:
  .word 1

  .data
y:
  .word 2

  .data
z:
  .word 3

  .data
a:
  .word 4

  .data
b:
  .word 5

  .data
c:
  .word 6

  .data
d:
  .word 7

  .data
e:
  .word 8

  .data
f:
  .word 9

  .data
g:
  .word 10

  .data
h:
  .word 11

  .data
i:
  .word 12

  .data
j:
  .word 13

  .data
k:
  .word 14

  .data
l:
  .word 15

  .data
m:
  .word 16

  .data
n:
  .word 17

  .data
o:
  .word 18

  .data
p:
  .word 19

  .data
q:
  .word 20

  .text
  .globl main
main:
  addi sp, sp, -720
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
  la t2, x
  lw t0, 0(t2)
  sw t0, 80(sp)
  lw t0, 80(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  la t2, x
  sw t0, 0(t2)
  la t2, y
  lw t0, 0(t2)
  sw t0, 88(sp)
  lw t0, 88(sp)
  li t1, 2
  add t0, t0, t1
  sw t0, 92(sp)
  lw t0, 92(sp)
  la t2, y
  sw t0, 0(t2)
  la t2, z
  lw t0, 0(t2)
  sw t0, 96(sp)
  lw t0, 96(sp)
  li t1, 3
  add t0, t0, t1
  sw t0, 100(sp)
  lw t0, 100(sp)
  la t2, z
  sw t0, 0(t2)
  la t2, a
  lw t0, 0(t2)
  sw t0, 104(sp)
  lw t0, 104(sp)
  li t1, 4
  add t0, t0, t1
  sw t0, 108(sp)
  lw t0, 108(sp)
  la t2, a
  sw t0, 0(t2)
  la t2, b
  lw t0, 0(t2)
  sw t0, 112(sp)
  lw t0, 112(sp)
  li t1, 5
  add t0, t0, t1
  sw t0, 116(sp)
  lw t0, 116(sp)
  la t2, b
  sw t0, 0(t2)
  la t2, c
  lw t0, 0(t2)
  sw t0, 120(sp)
  lw t0, 120(sp)
  li t1, 6
  add t0, t0, t1
  sw t0, 124(sp)
  lw t0, 124(sp)
  la t2, c
  sw t0, 0(t2)
  la t2, d
  lw t0, 0(t2)
  sw t0, 128(sp)
  lw t0, 128(sp)
  li t1, 7
  add t0, t0, t1
  sw t0, 132(sp)
  lw t0, 132(sp)
  la t2, d
  sw t0, 0(t2)
  la t2, e
  lw t0, 0(t2)
  sw t0, 136(sp)
  lw t0, 136(sp)
  li t1, 8
  add t0, t0, t1
  sw t0, 140(sp)
  lw t0, 140(sp)
  la t2, e
  sw t0, 0(t2)
  la t2, f
  lw t0, 0(t2)
  sw t0, 144(sp)
  lw t0, 144(sp)
  li t1, 9
  add t0, t0, t1
  sw t0, 148(sp)
  lw t0, 148(sp)
  la t2, f
  sw t0, 0(t2)
  la t2, g
  lw t0, 0(t2)
  sw t0, 152(sp)
  lw t0, 152(sp)
  li t1, 10
  add t0, t0, t1
  sw t0, 156(sp)
  lw t0, 156(sp)
  la t2, g
  sw t0, 0(t2)
  la t2, h
  lw t0, 0(t2)
  sw t0, 160(sp)
  lw t0, 160(sp)
  li t1, 11
  add t0, t0, t1
  sw t0, 164(sp)
  lw t0, 164(sp)
  la t2, h
  sw t0, 0(t2)
  la t2, i
  lw t0, 0(t2)
  sw t0, 168(sp)
  lw t0, 168(sp)
  li t1, 12
  add t0, t0, t1
  sw t0, 172(sp)
  lw t0, 172(sp)
  la t2, i
  sw t0, 0(t2)
  la t2, j
  lw t0, 0(t2)
  sw t0, 176(sp)
  lw t0, 176(sp)
  li t1, 13
  add t0, t0, t1
  sw t0, 180(sp)
  lw t0, 180(sp)
  la t2, j
  sw t0, 0(t2)
  la t2, k
  lw t0, 0(t2)
  sw t0, 184(sp)
  lw t0, 184(sp)
  li t1, 14
  add t0, t0, t1
  sw t0, 188(sp)
  lw t0, 188(sp)
  la t2, k
  sw t0, 0(t2)
  la t2, l
  lw t0, 0(t2)
  sw t0, 192(sp)
  lw t0, 192(sp)
  li t1, 15
  add t0, t0, t1
  sw t0, 196(sp)
  lw t0, 196(sp)
  la t2, l
  sw t0, 0(t2)
  la t2, m
  lw t0, 0(t2)
  sw t0, 200(sp)
  lw t0, 200(sp)
  li t1, 16
  add t0, t0, t1
  sw t0, 204(sp)
  lw t0, 204(sp)
  la t2, m
  sw t0, 0(t2)
  la t2, n
  lw t0, 0(t2)
  sw t0, 208(sp)
  lw t0, 208(sp)
  li t1, 17
  add t0, t0, t1
  sw t0, 212(sp)
  lw t0, 212(sp)
  la t2, n
  sw t0, 0(t2)
  la t2, o
  lw t0, 0(t2)
  sw t0, 216(sp)
  lw t0, 216(sp)
  li t1, 18
  add t0, t0, t1
  sw t0, 220(sp)
  lw t0, 220(sp)
  la t2, o
  sw t0, 0(t2)
  la t2, p
  lw t0, 0(t2)
  sw t0, 224(sp)
  lw t0, 224(sp)
  li t1, 19
  add t0, t0, t1
  sw t0, 228(sp)
  lw t0, 228(sp)
  la t2, p
  sw t0, 0(t2)
  la t2, q
  lw t0, 0(t2)
  sw t0, 232(sp)
  lw t0, 232(sp)
  li t1, 20
  add t0, t0, t1
  sw t0, 236(sp)
  lw t0, 236(sp)
  la t2, q
  sw t0, 0(t2)
  lw t0, 0(sp)
  sw t0, 240(sp)
  lw t0, 240(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 244(sp)
  lw t0, 244(sp)
  sw t0, 0(sp)
  lw t0, 4(sp)
  sw t0, 248(sp)
  lw t0, 248(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 252(sp)
  lw t0, 252(sp)
  sw t0, 4(sp)
  lw t0, 8(sp)
  sw t0, 256(sp)
  lw t0, 256(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 260(sp)
  lw t0, 260(sp)
  sw t0, 8(sp)
  lw t0, 12(sp)
  sw t0, 264(sp)
  lw t0, 264(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 268(sp)
  lw t0, 268(sp)
  sw t0, 12(sp)
  lw t0, 16(sp)
  sw t0, 272(sp)
  lw t0, 272(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 276(sp)
  lw t0, 276(sp)
  sw t0, 16(sp)
  lw t0, 20(sp)
  sw t0, 280(sp)
  lw t0, 280(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 284(sp)
  lw t0, 284(sp)
  sw t0, 20(sp)
  lw t0, 24(sp)
  sw t0, 288(sp)
  lw t0, 288(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 292(sp)
  lw t0, 292(sp)
  sw t0, 24(sp)
  lw t0, 28(sp)
  sw t0, 296(sp)
  lw t0, 296(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 300(sp)
  lw t0, 300(sp)
  sw t0, 28(sp)
  lw t0, 32(sp)
  sw t0, 304(sp)
  lw t0, 304(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 308(sp)
  lw t0, 308(sp)
  sw t0, 32(sp)
  lw t0, 36(sp)
  sw t0, 312(sp)
  lw t0, 312(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 316(sp)
  lw t0, 316(sp)
  sw t0, 36(sp)
  lw t0, 40(sp)
  sw t0, 320(sp)
  lw t0, 320(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 324(sp)
  lw t0, 324(sp)
  sw t0, 40(sp)
  lw t0, 44(sp)
  sw t0, 328(sp)
  lw t0, 328(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 332(sp)
  lw t0, 332(sp)
  sw t0, 44(sp)
  lw t0, 48(sp)
  sw t0, 336(sp)
  lw t0, 336(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 340(sp)
  lw t0, 340(sp)
  sw t0, 48(sp)
  lw t0, 52(sp)
  sw t0, 344(sp)
  lw t0, 344(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 348(sp)
  lw t0, 348(sp)
  sw t0, 52(sp)
  lw t0, 56(sp)
  sw t0, 352(sp)
  lw t0, 352(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 356(sp)
  lw t0, 356(sp)
  sw t0, 56(sp)
  lw t0, 60(sp)
  sw t0, 360(sp)
  lw t0, 360(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 364(sp)
  lw t0, 364(sp)
  sw t0, 60(sp)
  lw t0, 64(sp)
  sw t0, 368(sp)
  lw t0, 368(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 372(sp)
  lw t0, 372(sp)
  sw t0, 64(sp)
  lw t0, 68(sp)
  sw t0, 376(sp)
  lw t0, 376(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 380(sp)
  lw t0, 380(sp)
  sw t0, 68(sp)
  lw t0, 72(sp)
  sw t0, 384(sp)
  lw t0, 384(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 388(sp)
  lw t0, 388(sp)
  sw t0, 72(sp)
  lw t0, 76(sp)
  sw t0, 392(sp)
  lw t0, 392(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 396(sp)
  lw t0, 396(sp)
  sw t0, 76(sp)
  lw t0, 0(sp)
  sw t0, 400(sp)
  lw t0, 4(sp)
  sw t0, 404(sp)
  lw t0, 400(sp)
  lw t1, 404(sp)
  add t0, t0, t1
  sw t0, 408(sp)
  lw t0, 8(sp)
  sw t0, 412(sp)
  lw t0, 408(sp)
  lw t1, 412(sp)
  add t0, t0, t1
  sw t0, 416(sp)
  lw t0, 12(sp)
  sw t0, 420(sp)
  lw t0, 416(sp)
  lw t1, 420(sp)
  add t0, t0, t1
  sw t0, 424(sp)
  lw t0, 16(sp)
  sw t0, 428(sp)
  lw t0, 424(sp)
  lw t1, 428(sp)
  add t0, t0, t1
  sw t0, 432(sp)
  lw t0, 20(sp)
  sw t0, 436(sp)
  lw t0, 432(sp)
  lw t1, 436(sp)
  add t0, t0, t1
  sw t0, 440(sp)
  lw t0, 24(sp)
  sw t0, 444(sp)
  lw t0, 440(sp)
  lw t1, 444(sp)
  add t0, t0, t1
  sw t0, 448(sp)
  lw t0, 28(sp)
  sw t0, 452(sp)
  lw t0, 448(sp)
  lw t1, 452(sp)
  add t0, t0, t1
  sw t0, 456(sp)
  lw t0, 32(sp)
  sw t0, 460(sp)
  lw t0, 456(sp)
  lw t1, 460(sp)
  add t0, t0, t1
  sw t0, 464(sp)
  lw t0, 36(sp)
  sw t0, 468(sp)
  lw t0, 464(sp)
  lw t1, 468(sp)
  add t0, t0, t1
  sw t0, 472(sp)
  lw t0, 40(sp)
  sw t0, 476(sp)
  lw t0, 472(sp)
  lw t1, 476(sp)
  add t0, t0, t1
  sw t0, 480(sp)
  lw t0, 44(sp)
  sw t0, 484(sp)
  lw t0, 480(sp)
  lw t1, 484(sp)
  add t0, t0, t1
  sw t0, 488(sp)
  lw t0, 48(sp)
  sw t0, 492(sp)
  lw t0, 488(sp)
  lw t1, 492(sp)
  add t0, t0, t1
  sw t0, 496(sp)
  lw t0, 52(sp)
  sw t0, 500(sp)
  lw t0, 496(sp)
  lw t1, 500(sp)
  add t0, t0, t1
  sw t0, 504(sp)
  lw t0, 56(sp)
  sw t0, 508(sp)
  lw t0, 504(sp)
  lw t1, 508(sp)
  add t0, t0, t1
  sw t0, 512(sp)
  lw t0, 60(sp)
  sw t0, 516(sp)
  lw t0, 512(sp)
  lw t1, 516(sp)
  add t0, t0, t1
  sw t0, 520(sp)
  lw t0, 64(sp)
  sw t0, 524(sp)
  lw t0, 520(sp)
  lw t1, 524(sp)
  add t0, t0, t1
  sw t0, 528(sp)
  lw t0, 68(sp)
  sw t0, 532(sp)
  lw t0, 528(sp)
  lw t1, 532(sp)
  add t0, t0, t1
  sw t0, 536(sp)
  lw t0, 72(sp)
  sw t0, 540(sp)
  lw t0, 536(sp)
  lw t1, 540(sp)
  add t0, t0, t1
  sw t0, 544(sp)
  lw t0, 76(sp)
  sw t0, 548(sp)
  lw t0, 544(sp)
  lw t1, 548(sp)
  add t0, t0, t1
  sw t0, 552(sp)
  la t2, x
  lw t0, 0(t2)
  sw t0, 556(sp)
  lw t0, 552(sp)
  lw t1, 556(sp)
  add t0, t0, t1
  sw t0, 560(sp)
  la t2, y
  lw t0, 0(t2)
  sw t0, 564(sp)
  lw t0, 560(sp)
  lw t1, 564(sp)
  add t0, t0, t1
  sw t0, 568(sp)
  la t2, z
  lw t0, 0(t2)
  sw t0, 572(sp)
  lw t0, 568(sp)
  lw t1, 572(sp)
  add t0, t0, t1
  sw t0, 576(sp)
  la t2, a
  lw t0, 0(t2)
  sw t0, 580(sp)
  lw t0, 576(sp)
  lw t1, 580(sp)
  add t0, t0, t1
  sw t0, 584(sp)
  la t2, b
  lw t0, 0(t2)
  sw t0, 588(sp)
  lw t0, 584(sp)
  lw t1, 588(sp)
  add t0, t0, t1
  sw t0, 592(sp)
  la t2, c
  lw t0, 0(t2)
  sw t0, 596(sp)
  lw t0, 592(sp)
  lw t1, 596(sp)
  add t0, t0, t1
  sw t0, 600(sp)
  la t2, d
  lw t0, 0(t2)
  sw t0, 604(sp)
  lw t0, 600(sp)
  lw t1, 604(sp)
  add t0, t0, t1
  sw t0, 608(sp)
  la t2, e
  lw t0, 0(t2)
  sw t0, 612(sp)
  lw t0, 608(sp)
  lw t1, 612(sp)
  add t0, t0, t1
  sw t0, 616(sp)
  la t2, f
  lw t0, 0(t2)
  sw t0, 620(sp)
  lw t0, 616(sp)
  lw t1, 620(sp)
  add t0, t0, t1
  sw t0, 624(sp)
  la t2, g
  lw t0, 0(t2)
  sw t0, 628(sp)
  lw t0, 624(sp)
  lw t1, 628(sp)
  add t0, t0, t1
  sw t0, 632(sp)
  la t2, h
  lw t0, 0(t2)
  sw t0, 636(sp)
  lw t0, 632(sp)
  lw t1, 636(sp)
  add t0, t0, t1
  sw t0, 640(sp)
  la t2, i
  lw t0, 0(t2)
  sw t0, 644(sp)
  lw t0, 640(sp)
  lw t1, 644(sp)
  add t0, t0, t1
  sw t0, 648(sp)
  la t2, j
  lw t0, 0(t2)
  sw t0, 652(sp)
  lw t0, 648(sp)
  lw t1, 652(sp)
  add t0, t0, t1
  sw t0, 656(sp)
  la t2, k
  lw t0, 0(t2)
  sw t0, 660(sp)
  lw t0, 656(sp)
  lw t1, 660(sp)
  add t0, t0, t1
  sw t0, 664(sp)
  la t2, l
  lw t0, 0(t2)
  sw t0, 668(sp)
  lw t0, 664(sp)
  lw t1, 668(sp)
  add t0, t0, t1
  sw t0, 672(sp)
  la t2, m
  lw t0, 0(t2)
  sw t0, 676(sp)
  lw t0, 672(sp)
  lw t1, 676(sp)
  add t0, t0, t1
  sw t0, 680(sp)
  la t2, n
  lw t0, 0(t2)
  sw t0, 684(sp)
  lw t0, 680(sp)
  lw t1, 684(sp)
  add t0, t0, t1
  sw t0, 688(sp)
  la t2, o
  lw t0, 0(t2)
  sw t0, 692(sp)
  lw t0, 688(sp)
  lw t1, 692(sp)
  add t0, t0, t1
  sw t0, 696(sp)
  la t2, p
  lw t0, 0(t2)
  sw t0, 700(sp)
  lw t0, 696(sp)
  lw t1, 700(sp)
  add t0, t0, t1
  sw t0, 704(sp)
  la t2, q
  lw t0, 0(t2)
  sw t0, 708(sp)
  lw t0, 704(sp)
  lw t1, 708(sp)
  add t0, t0, t1
  sw t0, 712(sp)
  lw a0, 712(sp)

done:
  addi sp, sp, 720
  li a7, 93
  ecall
