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
  addi sp, sp, -624
mainEntry:
  li t0, 1
  mv s0, t0
  li t0, 2
  mv s1, t0
  li t0, 3
  mv a1, t0
  li t0, 4
  mv a2, t0
  li t0, 5
  mv a3, t0
  li t0, 6
  mv a4, t0
  li t0, 7
  mv a5, t0
  li t0, 8
  mv a6, t0
  li t0, 9
  mv a7, t0
  li t0, 10
  mv s2, t0
  li t0, 11
  mv s3, t0
  li t0, 12
  mv s4, t0
  li t0, 13
  mv s5, t0
  li t0, 14
  mv s6, t0
  li t0, 15
  mv s7, t0
  li t0, 16
  mv s8, t0
  li t0, 17
  mv s9, t0
  li t0, 18
  mv s10, t0
  li t0, 19
  mv s11, t0
  li t0, 20
  mv t3, t0
  la t2, x
  lw t4, 0(t2)
  li t1, 1
  add t5, t4, t1
  la t2, x
  sw t5, 0(t2)
  la t2, y
  lw t6, 0(t2)
  li t1, 2
  add 0(sp), t6, t1
  la t2, 0(sp)
  lw t0, 0(t2)
  la t2, y
  sw t0, 0(t2)
  la t2, z
  lw t0, 0(t2)
  la t2, 4(sp)
  sw t0, 0(t2)
  li t1, 3
  add 8(sp), 4(sp), t1
  la t2, 8(sp)
  lw t0, 0(t2)
  la t2, z
  sw t0, 0(t2)
  la t2, a
  lw t0, 0(t2)
  la t2, 12(sp)
  sw t0, 0(t2)
  li t1, 4
  add 16(sp), 12(sp), t1
  la t2, 16(sp)
  lw t0, 0(t2)
  la t2, a
  sw t0, 0(t2)
  la t2, b
  lw t0, 0(t2)
  la t2, 20(sp)
  sw t0, 0(t2)
  li t1, 5
  add 24(sp), 20(sp), t1
  la t2, 24(sp)
  lw t0, 0(t2)
  la t2, b
  sw t0, 0(t2)
  la t2, c
  lw t0, 0(t2)
  la t2, 28(sp)
  sw t0, 0(t2)
  li t1, 6
  add 32(sp), 28(sp), t1
  la t2, 32(sp)
  lw t0, 0(t2)
  la t2, c
  sw t0, 0(t2)
  la t2, d
  lw t0, 0(t2)
  la t2, 36(sp)
  sw t0, 0(t2)
  li t1, 7
  add 40(sp), 36(sp), t1
  la t2, 40(sp)
  lw t0, 0(t2)
  la t2, d
  sw t0, 0(t2)
  la t2, e
  lw t0, 0(t2)
  la t2, 44(sp)
  sw t0, 0(t2)
  li t1, 8
  add 48(sp), 44(sp), t1
  la t2, 48(sp)
  lw t0, 0(t2)
  la t2, e
  sw t0, 0(t2)
  la t2, f
  lw t0, 0(t2)
  la t2, 52(sp)
  sw t0, 0(t2)
  li t1, 9
  add 56(sp), 52(sp), t1
  la t2, 56(sp)
  lw t0, 0(t2)
  la t2, f
  sw t0, 0(t2)
  la t2, g
  lw t0, 0(t2)
  la t2, 60(sp)
  sw t0, 0(t2)
  li t1, 10
  add 64(sp), 60(sp), t1
  la t2, 64(sp)
  lw t0, 0(t2)
  la t2, g
  sw t0, 0(t2)
  la t2, h
  lw t0, 0(t2)
  la t2, 68(sp)
  sw t0, 0(t2)
  li t1, 11
  add 72(sp), 68(sp), t1
  la t2, 72(sp)
  lw t0, 0(t2)
  la t2, h
  sw t0, 0(t2)
  la t2, i
  lw t0, 0(t2)
  la t2, 76(sp)
  sw t0, 0(t2)
  li t1, 12
  add 80(sp), 76(sp), t1
  la t2, 80(sp)
  lw t0, 0(t2)
  la t2, i
  sw t0, 0(t2)
  la t2, j
  lw t0, 0(t2)
  la t2, 84(sp)
  sw t0, 0(t2)
  li t1, 13
  add 88(sp), 84(sp), t1
  la t2, 88(sp)
  lw t0, 0(t2)
  la t2, j
  sw t0, 0(t2)
  la t2, k
  lw t0, 0(t2)
  la t2, 92(sp)
  sw t0, 0(t2)
  li t1, 14
  add 96(sp), 92(sp), t1
  la t2, 96(sp)
  lw t0, 0(t2)
  la t2, k
  sw t0, 0(t2)
  la t2, l
  lw t0, 0(t2)
  la t2, 100(sp)
  sw t0, 0(t2)
  li t1, 15
  add 104(sp), 100(sp), t1
  la t2, 104(sp)
  lw t0, 0(t2)
  la t2, l
  sw t0, 0(t2)
  la t2, m
  lw t0, 0(t2)
  la t2, 108(sp)
  sw t0, 0(t2)
  li t1, 16
  add 112(sp), 108(sp), t1
  la t2, 112(sp)
  lw t0, 0(t2)
  la t2, m
  sw t0, 0(t2)
  la t2, n
  lw t0, 0(t2)
  la t2, 116(sp)
  sw t0, 0(t2)
  li t1, 17
  add 120(sp), 116(sp), t1
  la t2, 120(sp)
  lw t0, 0(t2)
  la t2, n
  sw t0, 0(t2)
  la t2, o
  lw t0, 0(t2)
  la t2, 124(sp)
  sw t0, 0(t2)
  li t1, 18
  add 128(sp), 124(sp), t1
  la t2, 128(sp)
  lw t0, 0(t2)
  la t2, o
  sw t0, 0(t2)
  la t2, p
  lw t0, 0(t2)
  la t2, 132(sp)
  sw t0, 0(t2)
  li t1, 19
  add 136(sp), 132(sp), t1
  la t2, 136(sp)
  lw t0, 0(t2)
  la t2, p
  sw t0, 0(t2)
  la t2, q
  lw t0, 0(t2)
  la t2, 140(sp)
  sw t0, 0(t2)
  li t1, 20
  add 144(sp), 140(sp), t1
  la t2, 144(sp)
  lw t0, 0(t2)
  la t2, q
  sw t0, 0(t2)
  la t2, 148(sp)
  lw s0, 0(t2)
  mul 152(sp), 148(sp), 2
  la t2, 152(sp)
  lw t0, 0(t2)
  mv s0, t0
  la t2, 156(sp)
  lw s1, 0(t2)
  mul 160(sp), 156(sp), 2
  la t2, 160(sp)
  lw t0, 0(t2)
  mv s1, t0
  la t2, 164(sp)
  lw a1, 0(t2)
  mul 168(sp), 164(sp), 2
  la t2, 168(sp)
  lw t0, 0(t2)
  mv a1, t0
  la t2, 172(sp)
  lw a2, 0(t2)
  mul 176(sp), 172(sp), 2
  la t2, 176(sp)
  lw t0, 0(t2)
  mv a2, t0
  la t2, 180(sp)
  lw a3, 0(t2)
  mul 184(sp), 180(sp), 2
  la t2, 184(sp)
  lw t0, 0(t2)
  mv a3, t0
  la t2, 188(sp)
  lw a4, 0(t2)
  mul 192(sp), 188(sp), 2
  la t2, 192(sp)
  lw t0, 0(t2)
  mv a4, t0
  la t2, 196(sp)
  lw a5, 0(t2)
  mul 200(sp), 196(sp), 2
  la t2, 200(sp)
  lw t0, 0(t2)
  mv a5, t0
  la t2, 204(sp)
  lw a6, 0(t2)
  mul 208(sp), 204(sp), 2
  la t2, 208(sp)
  lw t0, 0(t2)
  mv a6, t0
  la t2, 212(sp)
  lw a7, 0(t2)
  mul 216(sp), 212(sp), 2
  la t2, 216(sp)
  lw t0, 0(t2)
  mv a7, t0
  la t2, 220(sp)
  lw s2, 0(t2)
  mul 224(sp), 220(sp), 2
  la t2, 224(sp)
  lw t0, 0(t2)
  mv s2, t0
  la t2, 228(sp)
  lw s3, 0(t2)
  mul 232(sp), 228(sp), 2
  la t2, 232(sp)
  lw t0, 0(t2)
  mv s3, t0
  la t2, 236(sp)
  lw s4, 0(t2)
  mul 240(sp), 236(sp), 2
  la t2, 240(sp)
  lw t0, 0(t2)
  mv s4, t0
  la t2, 244(sp)
  lw s5, 0(t2)
  mul 248(sp), 244(sp), 2
  la t2, 248(sp)
  lw t0, 0(t2)
  mv s5, t0
  la t2, 252(sp)
  lw s6, 0(t2)
  mul 256(sp), 252(sp), 2
  la t2, 256(sp)
  lw t0, 0(t2)
  mv s6, t0
  la t2, 260(sp)
  lw s7, 0(t2)
  mul 264(sp), 260(sp), 2
  la t2, 264(sp)
  lw t0, 0(t2)
  mv s7, t0
  la t2, 268(sp)
  lw s8, 0(t2)
  mul 272(sp), 268(sp), 2
  la t2, 272(sp)
  lw t0, 0(t2)
  mv s8, t0
  la t2, 276(sp)
  lw s9, 0(t2)
  mul 280(sp), 276(sp), 2
  la t2, 280(sp)
  lw t0, 0(t2)
  mv s9, t0
  la t2, 284(sp)
  lw s10, 0(t2)
  mul 288(sp), 284(sp), 2
  la t2, 288(sp)
  lw t0, 0(t2)
  mv s10, t0
  la t2, 292(sp)
  lw s11, 0(t2)
  mul 296(sp), 292(sp), 2
  la t2, 296(sp)
  lw t0, 0(t2)
  mv s11, t0
  la t2, 300(sp)
  lw t3, 0(t2)
  mul 304(sp), 300(sp), 2
  la t2, 304(sp)
  lw t0, 0(t2)
  mv t3, t0
  la t2, 308(sp)
  lw s0, 0(t2)
  la t2, 312(sp)
  lw s1, 0(t2)
  add 316(sp), 308(sp), 312(sp)
  la t2, 320(sp)
  lw a1, 0(t2)
  add 324(sp), 316(sp), 320(sp)
  la t2, 328(sp)
  lw a2, 0(t2)
  add 332(sp), 324(sp), 328(sp)
  la t2, 336(sp)
  lw a3, 0(t2)
  add 340(sp), 332(sp), 336(sp)
  la t2, 344(sp)
  lw a4, 0(t2)
  add 348(sp), 340(sp), 344(sp)
  la t2, 352(sp)
  lw a5, 0(t2)
  add 356(sp), 348(sp), 352(sp)
  la t2, 360(sp)
  lw a6, 0(t2)
  add 364(sp), 356(sp), 360(sp)
  la t2, 368(sp)
  lw a7, 0(t2)
  add 372(sp), 364(sp), 368(sp)
  la t2, 376(sp)
  lw s2, 0(t2)
  add 380(sp), 372(sp), 376(sp)
  la t2, 384(sp)
  lw s3, 0(t2)
  add 388(sp), 380(sp), 384(sp)
  la t2, 392(sp)
  lw s4, 0(t2)
  add 396(sp), 388(sp), 392(sp)
  la t2, 400(sp)
  lw s5, 0(t2)
  add 404(sp), 396(sp), 400(sp)
  la t2, 408(sp)
  lw s6, 0(t2)
  add 412(sp), 404(sp), 408(sp)
  la t2, 416(sp)
  lw s7, 0(t2)
  add 420(sp), 412(sp), 416(sp)
  la t2, 424(sp)
  lw s8, 0(t2)
  add 428(sp), 420(sp), 424(sp)
  la t2, 432(sp)
  lw s9, 0(t2)
  add 436(sp), 428(sp), 432(sp)
  la t2, 440(sp)
  lw s10, 0(t2)
  add 444(sp), 436(sp), 440(sp)
  la t2, 448(sp)
  lw s11, 0(t2)
  add 452(sp), 444(sp), 448(sp)
  la t2, 456(sp)
  lw t3, 0(t2)
  add 460(sp), 452(sp), 456(sp)
  la t2, x
  lw t0, 0(t2)
  la t2, 464(sp)
  sw t0, 0(t2)
  add 468(sp), 460(sp), 464(sp)
  la t2, y
  lw t0, 0(t2)
  la t2, 472(sp)
  sw t0, 0(t2)
  add 476(sp), 468(sp), 472(sp)
  la t2, z
  lw t0, 0(t2)
  la t2, 480(sp)
  sw t0, 0(t2)
  add 484(sp), 476(sp), 480(sp)
  la t2, a
  lw t0, 0(t2)
  la t2, 488(sp)
  sw t0, 0(t2)
  add 492(sp), 484(sp), 488(sp)
  la t2, b
  lw t0, 0(t2)
  la t2, 496(sp)
  sw t0, 0(t2)
  add 500(sp), 492(sp), 496(sp)
  la t2, c
  lw t0, 0(t2)
  la t2, 504(sp)
  sw t0, 0(t2)
  add 508(sp), 500(sp), 504(sp)
  la t2, d
  lw t0, 0(t2)
  la t2, 512(sp)
  sw t0, 0(t2)
  add 516(sp), 508(sp), 512(sp)
  la t2, e
  lw t0, 0(t2)
  la t2, 520(sp)
  sw t0, 0(t2)
  add 524(sp), 516(sp), 520(sp)
  la t2, f
  lw t0, 0(t2)
  la t2, 528(sp)
  sw t0, 0(t2)
  add 532(sp), 524(sp), 528(sp)
  la t2, g
  lw t0, 0(t2)
  la t2, 536(sp)
  sw t0, 0(t2)
  add 540(sp), 532(sp), 536(sp)
  la t2, h
  lw t0, 0(t2)
  la t2, 544(sp)
  sw t0, 0(t2)
  add 548(sp), 540(sp), 544(sp)
  la t2, i
  lw t0, 0(t2)
  la t2, 552(sp)
  sw t0, 0(t2)
  add 556(sp), 548(sp), 552(sp)
  la t2, j
  lw t0, 0(t2)
  la t2, 560(sp)
  sw t0, 0(t2)
  add 564(sp), 556(sp), 560(sp)
  la t2, k
  lw t0, 0(t2)
  la t2, 568(sp)
  sw t0, 0(t2)
  add 572(sp), 564(sp), 568(sp)
  la t2, l
  lw t0, 0(t2)
  la t2, 576(sp)
  sw t0, 0(t2)
  add 580(sp), 572(sp), 576(sp)
  la t2, m
  lw t0, 0(t2)
  la t2, 584(sp)
  sw t0, 0(t2)
  add 588(sp), 580(sp), 584(sp)
  la t2, n
  lw t0, 0(t2)
  la t2, 592(sp)
  sw t0, 0(t2)
  add 596(sp), 588(sp), 592(sp)
  la t2, o
  lw t0, 0(t2)
  la t2, 600(sp)
  sw t0, 0(t2)
  add 604(sp), 596(sp), 600(sp)
  la t2, p
  lw t0, 0(t2)
  la t2, 608(sp)
  sw t0, 0(t2)
  add 612(sp), 604(sp), 608(sp)
  la t2, q
  lw t0, 0(t2)
  la t2, 616(sp)
  sw t0, 0(t2)
  add 620(sp), 612(sp), 616(sp)
  li a0, 620(sp)
  addi sp, sp, 0
  li a7, 93
  ecall
