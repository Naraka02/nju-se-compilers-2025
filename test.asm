  .data
gc1:
  .word 2

  .data
gc2:
  .word 5

  .data
gc3:
  .word 7

  .data
g1:
  .word 3

  .data
g2:
  .word 11

  .data
g3:
  .word 13

  .data
g4:
  .word 17

  .text
  .globl main
main:
  addi sp, sp, -1024
mainEntry:
  la t2, gc1
  lw t0, 0(t2)
  sw t0, 4(sp)
  lw t0, 4(sp)
  li t1, 3
  mul t0, t0, t1
  sw t0, 8(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 12(sp)
  lw t0, 8(sp)
  lw t1, 12(sp)
  add t0, t0, t1
  sw t0, 16(sp)
  lw t0, 16(sp)
  sw t0, 0(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 20(sp)
  lw t0, 20(sp)
  li t1, 6
  rem t0, t0, t1
  sw t0, 24(sp)
  la t2, gc2
  lw t0, 0(t2)
  sw t0, 28(sp)
  lw t0, 24(sp)
  lw t1, 28(sp)
  mul t0, t0, t1
  sw t0, 32(sp)
  lw t0, 32(sp)
  sw t0, 36(sp)
  lw t0, 0(sp)
  sw t0, 44(sp)
  lw t0, 44(sp)
  li t1, 8
  mul t0, t0, t1
  sw t0, 48(sp)
  lw t0, 48(sp)
  sw t0, 40(sp)
  lw t0, 36(sp)
  sw t0, 56(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 60(sp)
  lw t0, 56(sp)
  lw t1, 60(sp)
  add t0, t0, t1
  sw t0, 64(sp)
  lw t0, 64(sp)
  li t1, 4
  div t0, t0, t1
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 52(sp)
  lw t0, 40(sp)
  sw t0, 72(sp)
  la t2, g4
  lw t0, 0(t2)
  sw t0, 76(sp)
  lw t0, 72(sp)
  lw t1, 76(sp)
  sub t0, t0, t1
  sw t0, 80(sp)
  lw t0, 80(sp)
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 92(sp)
  lw t0, 92(sp)
  li t1, 128
  rem t0, t0, t1
  sw t0, 96(sp)
  lw t0, 0(sp)
  sw t0, 100(sp)
  lw t0, 96(sp)
  lw t1, 100(sp)
  add t0, t0, t1
  sw t0, 104(sp)
  lw t0, 104(sp)
  sw t0, 88(sp)
  la t2, gc2
  lw t0, 0(t2)
  sw t0, 112(sp)
  lw t0, 112(sp)
  li t1, 3
  mul t0, t0, t1
  sw t0, 116(sp)
  lw t0, 88(sp)
  sw t0, 120(sp)
  lw t0, 120(sp)
  li t1, 8
  div t0, t0, t1
  sw t0, 124(sp)
  lw t0, 116(sp)
  lw t1, 124(sp)
  sub t0, t0, t1
  sw t0, 128(sp)
  lw t0, 128(sp)
  sw t0, 108(sp)
  lw t0, 108(sp)
  sw t0, 136(sp)
  li t0, 0
  lw t1, 136(sp)
  sub t0, t0, t1
  sw t0, 140(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 144(sp)
  la t2, gc1
  lw t0, 0(t2)
  sw t0, 148(sp)
  lw t0, 144(sp)
  lw t1, 148(sp)
  add t0, t0, t1
  sw t0, 152(sp)
  lw t0, 140(sp)
  lw t1, 152(sp)
  mul t0, t0, t1
  sw t0, 156(sp)
  lw t0, 156(sp)
  sw t0, 132(sp)
  lw t0, 132(sp)
  sw t0, 164(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 168(sp)
  lw t0, 168(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 172(sp)
  lw t0, 164(sp)
  lw t1, 172(sp)
  add t0, t0, t1
  sw t0, 176(sp)
  lw t0, 176(sp)
  sw t0, 160(sp)
  lw t0, 160(sp)
  sw t0, 180(sp)
  lw t0, 180(sp)
  li t1, 20
  rem t0, t0, t1
  sw t0, 184(sp)
  lw t0, 184(sp)
  li t1, 3
  mul t0, t0, t1
  sw t0, 188(sp)
  lw t0, 188(sp)
  sw t0, 192(sp)
  lw t0, 192(sp)
  sw t0, 200(sp)
  lw t0, 200(sp)
  li t1, 4
  mul t0, t0, t1
  sw t0, 204(sp)
  lw t0, 204(sp)
  li t1, 3
  add t0, t0, t1
  sw t0, 208(sp)
  lw t0, 208(sp)
  sw t0, 196(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 216(sp)
  lw t0, 216(sp)
  li t1, 5
  mul t0, t0, t1
  sw t0, 220(sp)
  lw t0, 196(sp)
  sw t0, 224(sp)
  lw t0, 224(sp)
  li t1, 7
  div t0, t0, t1
  sw t0, 228(sp)
  lw t0, 220(sp)
  lw t1, 228(sp)
  sub t0, t0, t1
  sw t0, 232(sp)
  lw t0, 84(sp)
  sw t0, 236(sp)
  lw t0, 236(sp)
  li t1, 10
  rem t0, t0, t1
  sw t0, 240(sp)
  lw t0, 240(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 244(sp)
  lw t0, 232(sp)
  lw t1, 244(sp)
  add t0, t0, t1
  sw t0, 248(sp)
  lw t0, 248(sp)
  sw t0, 212(sp)
  lw t0, 212(sp)
  sw t0, 252(sp)
  la t2, gc1
  lw t0, 0(t2)
  sw t0, 256(sp)
  lw t0, 252(sp)
  lw t1, 256(sp)
  mul t0, t0, t1
  sw t0, 260(sp)
  lw t0, 260(sp)
  sw t0, 264(sp)
  lw t0, 264(sp)
  sw t0, 272(sp)
  lw t0, 272(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 276(sp)
  lw t0, 276(sp)
  li t1, 31
  add t0, t0, t1
  sw t0, 280(sp)
  lw t0, 280(sp)
  sw t0, 268(sp)
  lw t0, 268(sp)
  sw t0, 288(sp)
  lw t0, 288(sp)
  li t1, 50
  rem t0, t0, t1
  sw t0, 292(sp)
  la t2, gc3
  lw t0, 0(t2)
  sw t0, 296(sp)
  lw t0, 292(sp)
  lw t1, 296(sp)
  add t0, t0, t1
  sw t0, 300(sp)
  lw t0, 300(sp)
  li t1, 32
  rem t0, t0, t1
  sw t0, 304(sp)
  lw t0, 304(sp)
  li t1, 3
  mul t0, t0, t1
  sw t0, 308(sp)
  lw t0, 308(sp)
  sw t0, 284(sp)
  lw t0, 284(sp)
  sw t0, 316(sp)
  lw t0, 316(sp)
  li t1, 8
  mul t0, t0, t1
  sw t0, 320(sp)
  lw t0, 320(sp)
  li t1, 17
  sub t0, t0, t1
  sw t0, 324(sp)
  lw t0, 324(sp)
  sw t0, 312(sp)
  lw t0, 312(sp)
  sw t0, 332(sp)
  lw t0, 332(sp)
  li t1, 10
  div t0, t0, t1
  sw t0, 336(sp)
  lw t0, 36(sp)
  sw t0, 340(sp)
  lw t0, 340(sp)
  li t1, 7
  rem t0, t0, t1
  sw t0, 344(sp)
  lw t0, 336(sp)
  lw t1, 344(sp)
  add t0, t0, t1
  sw t0, 348(sp)
  lw t0, 348(sp)
  sw t0, 328(sp)
  lw t0, 328(sp)
  sw t0, 352(sp)
  lw t0, 352(sp)
  li t1, 4
  mul t0, t0, t1
  sw t0, 356(sp)
  lw t0, 356(sp)
  li t1, 97
  rem t0, t0, t1
  sw t0, 360(sp)
  lw t0, 360(sp)
  sw t0, 364(sp)
  lw t0, 364(sp)
  sw t0, 372(sp)
  la t2, gc3
  lw t0, 0(t2)
  sw t0, 376(sp)
  lw t0, 372(sp)
  lw t1, 376(sp)
  mul t0, t0, t1
  sw t0, 380(sp)
  la t2, g4
  lw t0, 0(t2)
  sw t0, 384(sp)
  lw t0, 384(sp)
  li t1, 6
  rem t0, t0, t1
  sw t0, 388(sp)
  lw t0, 388(sp)
  li t1, 5
  mul t0, t0, t1
  sw t0, 392(sp)
  lw t0, 380(sp)
  lw t1, 392(sp)
  add t0, t0, t1
  sw t0, 396(sp)
  lw t0, 396(sp)
  sw t0, 368(sp)
  lw t0, 368(sp)
  sw t0, 400(sp)
  lw t0, 400(sp)
  li t1, 256
  rem t0, t0, t1
  sw t0, 404(sp)
  lw t0, 404(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 408(sp)
  lw t0, 408(sp)
  sw t0, 412(sp)
  lw t0, 412(sp)
  sw t0, 420(sp)
  lw t0, 420(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 424(sp)
  lw t0, 424(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 428(sp)
  lw t0, 428(sp)
  li t1, 3
  div t0, t0, t1
  sw t0, 432(sp)
  lw t0, 432(sp)
  sw t0, 416(sp)
  lw t0, 416(sp)
  sw t0, 440(sp)
  lw t0, 440(sp)
  li t1, 50
  rem t0, t0, t1
  sw t0, 444(sp)
  lw t0, 444(sp)
  li t1, 3
  mul t0, t0, t1
  sw t0, 448(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 452(sp)
  lw t0, 452(sp)
  li t1, 16
  mul t0, t0, t1
  sw t0, 456(sp)
  lw t0, 448(sp)
  lw t1, 456(sp)
  add t0, t0, t1
  sw t0, 460(sp)
  lw t0, 460(sp)
  sw t0, 436(sp)
  lw t0, 436(sp)
  sw t0, 464(sp)
  lw t0, 132(sp)
  sw t0, 468(sp)
  lw t0, 464(sp)
  lw t1, 468(sp)
  add t0, t0, t1
  sw t0, 472(sp)
  lw t0, 472(sp)
  sw t0, 476(sp)
  lw t0, 476(sp)
  sw t0, 484(sp)
  lw t0, 484(sp)
  li t1, 8
  mul t0, t0, t1
  sw t0, 488(sp)
  lw t0, 488(sp)
  li t1, 255
  sub t0, t0, t1
  sw t0, 492(sp)
  lw t0, 492(sp)
  sw t0, 480(sp)
  lw t0, 480(sp)
  sw t0, 500(sp)
  lw t0, 500(sp)
  li t1, 100
  rem t0, t0, t1
  sw t0, 504(sp)
  lw t0, 504(sp)
  li t1, 5
  mul t0, t0, t1
  sw t0, 508(sp)
  lw t0, 508(sp)
  li t1, 26
  add t0, t0, t1
  sw t0, 512(sp)
  lw t0, 512(sp)
  sw t0, 496(sp)
  lw t0, 496(sp)
  sw t0, 520(sp)
  lw t0, 520(sp)
  li t1, 5
  mul t0, t0, t1
  sw t0, 524(sp)
  lw t0, 524(sp)
  sw t0, 516(sp)
  lw t0, 516(sp)
  sw t0, 528(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 532(sp)
  lw t0, 532(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 536(sp)
  lw t0, 528(sp)
  lw t1, 536(sp)
  sub t0, t0, t1
  sw t0, 540(sp)
  lw t0, 540(sp)
  sw t0, 544(sp)
  lw t0, 544(sp)
  sw t0, 552(sp)
  la t2, gc2
  lw t0, 0(t2)
  sw t0, 556(sp)
  lw t0, 556(sp)
  li t1, 3
  rem t0, t0, t1
  sw t0, 560(sp)
  lw t0, 560(sp)
  li t1, 2
  add t0, t0, t1
  sw t0, 564(sp)
  lw t0, 552(sp)
  lw t1, 564(sp)
  div t0, t0, t1
  sw t0, 568(sp)
  lw t0, 568(sp)
  sw t0, 548(sp)
  lw t0, 0(sp)
  sw t0, 572(sp)
  lw t0, 160(sp)
  sw t0, 576(sp)
  lw t0, 572(sp)
  lw t1, 576(sp)
  add t0, t0, t1
  sw t0, 580(sp)
  lw t0, 368(sp)
  sw t0, 584(sp)
  lw t0, 580(sp)
  lw t1, 584(sp)
  add t0, t0, t1
  sw t0, 588(sp)
  lw t0, 588(sp)
  li t1, 97
  rem t0, t0, t1
  sw t0, 592(sp)
  lw t0, 592(sp)
  sw t0, 596(sp)
  lw t0, 596(sp)
  sw t0, 604(sp)
  lw t0, 604(sp)
  li t1, 4
  mul t0, t0, t1
  sw t0, 608(sp)
  lw t0, 608(sp)
  li t1, 13
  rem t0, t0, t1
  sw t0, 612(sp)
  li t0, 34
  lw t1, 612(sp)
  add t0, t0, t1
  sw t0, 616(sp)
  lw t0, 616(sp)
  sw t0, 600(sp)
  lw t0, 548(sp)
  sw t0, 620(sp)
  lw t0, 620(sp)
  li t1, 50
  rem t0, t0, t1
  sw t0, 624(sp)
  lw t0, 624(sp)
  li t1, 3
  mul t0, t0, t1
  sw t0, 628(sp)
  lw t0, 628(sp)
  sw t0, 632(sp)
  lw t0, 600(sp)
  sw t0, 640(sp)
  lw t0, 640(sp)
  li t1, 7
  mul t0, t0, t1
  sw t0, 644(sp)
  lw t0, 632(sp)
  sw t0, 648(sp)
  lw t0, 644(sp)
  lw t1, 648(sp)
  add t0, t0, t1
  sw t0, 652(sp)
  lw t0, 652(sp)
  sw t0, 636(sp)
  lw t0, 636(sp)
  sw t0, 656(sp)
  lw t0, 656(sp)
  li t1, 256
  add t0, t0, t1
  sw t0, 660(sp)
  lw t0, 660(sp)
  sw t0, 636(sp)
  lw t0, 636(sp)
  sw t0, 668(sp)
  lw t0, 668(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 672(sp)
  lw t0, 672(sp)
  li t1, 3
  add t0, t0, t1
  sw t0, 676(sp)
  lw t0, 676(sp)
  sw t0, 664(sp)
  lw t0, 664(sp)
  sw t0, 680(sp)
  lw t0, 680(sp)
  li t1, 1000
  rem t0, t0, t1
  sw t0, 684(sp)
  lw t0, 684(sp)
  li t1, 2
  mul t0, t0, t1
  sw t0, 688(sp)
  lw t0, 688(sp)
  sw t0, 692(sp)
  la t2, gc1
  lw t0, 0(t2)
  sw t0, 696(sp)
  la t2, gc2
  lw t0, 0(t2)
  sw t0, 700(sp)
  lw t0, 696(sp)
  lw t1, 700(sp)
  add t0, t0, t1
  sw t0, 704(sp)
  la t2, gc3
  lw t0, 0(t2)
  sw t0, 708(sp)
  lw t0, 704(sp)
  lw t1, 708(sp)
  add t0, t0, t1
  sw t0, 712(sp)
  la t2, g1
  lw t0, 0(t2)
  sw t0, 716(sp)
  lw t0, 712(sp)
  lw t1, 716(sp)
  add t0, t0, t1
  sw t0, 720(sp)
  la t2, g2
  lw t0, 0(t2)
  sw t0, 724(sp)
  lw t0, 720(sp)
  lw t1, 724(sp)
  add t0, t0, t1
  sw t0, 728(sp)
  la t2, g3
  lw t0, 0(t2)
  sw t0, 732(sp)
  lw t0, 728(sp)
  lw t1, 732(sp)
  add t0, t0, t1
  sw t0, 736(sp)
  la t2, g4
  lw t0, 0(t2)
  sw t0, 740(sp)
  lw t0, 736(sp)
  lw t1, 740(sp)
  add t0, t0, t1
  sw t0, 744(sp)
  lw t0, 0(sp)
  sw t0, 748(sp)
  lw t0, 744(sp)
  lw t1, 748(sp)
  add t0, t0, t1
  sw t0, 752(sp)
  lw t0, 36(sp)
  sw t0, 756(sp)
  lw t0, 752(sp)
  lw t1, 756(sp)
  add t0, t0, t1
  sw t0, 760(sp)
  lw t0, 40(sp)
  sw t0, 764(sp)
  lw t0, 760(sp)
  lw t1, 764(sp)
  add t0, t0, t1
  sw t0, 768(sp)
  lw t0, 52(sp)
  sw t0, 772(sp)
  lw t0, 768(sp)
  lw t1, 772(sp)
  add t0, t0, t1
  sw t0, 776(sp)
  lw t0, 84(sp)
  sw t0, 780(sp)
  lw t0, 776(sp)
  lw t1, 780(sp)
  add t0, t0, t1
  sw t0, 784(sp)
  lw t0, 88(sp)
  sw t0, 788(sp)
  lw t0, 784(sp)
  lw t1, 788(sp)
  add t0, t0, t1
  sw t0, 792(sp)
  lw t0, 108(sp)
  sw t0, 796(sp)
  lw t0, 792(sp)
  lw t1, 796(sp)
  add t0, t0, t1
  sw t0, 800(sp)
  lw t0, 132(sp)
  sw t0, 804(sp)
  lw t0, 800(sp)
  lw t1, 804(sp)
  add t0, t0, t1
  sw t0, 808(sp)
  lw t0, 160(sp)
  sw t0, 812(sp)
  lw t0, 808(sp)
  lw t1, 812(sp)
  add t0, t0, t1
  sw t0, 816(sp)
  lw t0, 192(sp)
  sw t0, 820(sp)
  lw t0, 816(sp)
  lw t1, 820(sp)
  add t0, t0, t1
  sw t0, 824(sp)
  lw t0, 196(sp)
  sw t0, 828(sp)
  lw t0, 824(sp)
  lw t1, 828(sp)
  add t0, t0, t1
  sw t0, 832(sp)
  lw t0, 212(sp)
  sw t0, 836(sp)
  lw t0, 832(sp)
  lw t1, 836(sp)
  add t0, t0, t1
  sw t0, 840(sp)
  lw t0, 264(sp)
  sw t0, 844(sp)
  lw t0, 840(sp)
  lw t1, 844(sp)
  add t0, t0, t1
  sw t0, 848(sp)
  lw t0, 268(sp)
  sw t0, 852(sp)
  lw t0, 848(sp)
  lw t1, 852(sp)
  add t0, t0, t1
  sw t0, 856(sp)
  lw t0, 284(sp)
  sw t0, 860(sp)
  lw t0, 856(sp)
  lw t1, 860(sp)
  add t0, t0, t1
  sw t0, 864(sp)
  lw t0, 312(sp)
  sw t0, 868(sp)
  lw t0, 864(sp)
  lw t1, 868(sp)
  add t0, t0, t1
  sw t0, 872(sp)
  lw t0, 328(sp)
  sw t0, 876(sp)
  lw t0, 872(sp)
  lw t1, 876(sp)
  add t0, t0, t1
  sw t0, 880(sp)
  lw t0, 364(sp)
  sw t0, 884(sp)
  lw t0, 880(sp)
  lw t1, 884(sp)
  add t0, t0, t1
  sw t0, 888(sp)
  lw t0, 368(sp)
  sw t0, 892(sp)
  lw t0, 888(sp)
  lw t1, 892(sp)
  add t0, t0, t1
  sw t0, 896(sp)
  lw t0, 412(sp)
  sw t0, 900(sp)
  lw t0, 896(sp)
  lw t1, 900(sp)
  add t0, t0, t1
  sw t0, 904(sp)
  lw t0, 416(sp)
  sw t0, 908(sp)
  lw t0, 904(sp)
  lw t1, 908(sp)
  add t0, t0, t1
  sw t0, 912(sp)
  lw t0, 436(sp)
  sw t0, 916(sp)
  lw t0, 912(sp)
  lw t1, 916(sp)
  add t0, t0, t1
  sw t0, 920(sp)
  lw t0, 476(sp)
  sw t0, 924(sp)
  lw t0, 920(sp)
  lw t1, 924(sp)
  add t0, t0, t1
  sw t0, 928(sp)
  lw t0, 480(sp)
  sw t0, 932(sp)
  lw t0, 928(sp)
  lw t1, 932(sp)
  add t0, t0, t1
  sw t0, 936(sp)
  lw t0, 496(sp)
  sw t0, 940(sp)
  lw t0, 936(sp)
  lw t1, 940(sp)
  add t0, t0, t1
  sw t0, 944(sp)
  lw t0, 516(sp)
  sw t0, 948(sp)
  lw t0, 944(sp)
  lw t1, 948(sp)
  add t0, t0, t1
  sw t0, 952(sp)
  lw t0, 544(sp)
  sw t0, 956(sp)
  lw t0, 952(sp)
  lw t1, 956(sp)
  add t0, t0, t1
  sw t0, 960(sp)
  lw t0, 548(sp)
  sw t0, 964(sp)
  lw t0, 960(sp)
  lw t1, 964(sp)
  add t0, t0, t1
  sw t0, 968(sp)
  lw t0, 596(sp)
  sw t0, 972(sp)
  lw t0, 968(sp)
  lw t1, 972(sp)
  add t0, t0, t1
  sw t0, 976(sp)
  lw t0, 600(sp)
  sw t0, 980(sp)
  lw t0, 976(sp)
  lw t1, 980(sp)
  add t0, t0, t1
  sw t0, 984(sp)
  lw t0, 632(sp)
  sw t0, 988(sp)
  lw t0, 984(sp)
  lw t1, 988(sp)
  add t0, t0, t1
  sw t0, 992(sp)
  lw t0, 636(sp)
  sw t0, 996(sp)
  lw t0, 992(sp)
  lw t1, 996(sp)
  add t0, t0, t1
  sw t0, 1000(sp)
  lw t0, 664(sp)
  sw t0, 1004(sp)
  lw t0, 1000(sp)
  lw t1, 1004(sp)
  add t0, t0, t1
  sw t0, 1008(sp)
  lw t0, 692(sp)
  sw t0, 1012(sp)
  lw t0, 1008(sp)
  lw t1, 1012(sp)
  add t0, t0, t1
  sw t0, 1016(sp)
  lw a0, 1016(sp)

done:
  addi sp, sp, 1024
  li a7, 93
  ecall
