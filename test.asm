  .text
  .globl main
main:
  addi sp, sp, -96
mainEntry:
  li t0, 1
  mv s11, t0
  li t0, 2
  mv a1, t0
  li t0, 3
  mv a2, t0
  li t0, 4
  mv a3, t0
  li t0, 5
  mv a4, t0
  li t0, 6
  mv a5, t0
  li t0, 7
  sw t0, 84(sp)
  li t0, 8
  sw t0, 0(sp)
  li t0, 9
  sw t0, 4(sp)
  li t0, 10
  sw t0, 8(sp)
  li t0, 11
  sw t0, 12(sp)
  li t0, 12
  sw t0, 16(sp)
  li t0, 13
  sw t0, 20(sp)
  li t0, 14
  sw t0, 24(sp)
  li t0, 15
  sw t0, 28(sp)
  li t0, 16
  sw t0, 32(sp)
  li t0, 17
  sw t0, 36(sp)
  li t0, 18
  sw t0, 40(sp)
  li t0, 19
  sw t0, 44(sp)
  li t0, 20
  sw t0, 48(sp)
  li t0, 21
  sw t0, 52(sp)
  li t0, 22
  sw t0, 56(sp)
  li t0, 23
  sw t0, 60(sp)
  li t0, 24
  sw t0, 64(sp)
  li t0, 25
  sw t0, 68(sp)
  li t0, 26
  sw t0, 72(sp)
  li t0, 0
  sw t0, 80(sp)
  j while.cond

while.cond:
  lw t0, 80(sp)
  mv a6, t0
  li t1, 8
  blt a6, t1, while.body
  j while.end

while.body:
  sw s11, 92(sp)
  mv s11, a1
  lw t0, 92(sp)
  mul a6, t0, s11
  mv a1, a2
  mv s11, a3
  rem a2, a1, s11
  add s11, a6, a2
  mv a2, a4
  mv a6, a5
  div a4, a2, a6
  sub a6, s11, a4
  sw a6, 76(sp)
  lw t0, 76(sp)
  mv a4, t0
  li t1, 50
  bgt a4, t1, if.then
  j if.else38

if.then:
  lw t0, 76(sp)
  mv s11, t0
  lw t0, 84(sp)
  mv a4, t0
  lw t0, 0(sp)
  mv a6, t0
  add a2, a4, a6
  mul a4, s11, a2
  lw t0, 4(sp)
  mv a2, t0
  div s11, a4, a2
  sw s11, 76(sp)
  lw t0, 76(sp)
  mv s11, t0
  li t1, 100
  blt s11, t1, if.then18
  j if.else

if.then18:
  lw t0, 8(sp)
  mv s11, t0
  lw t0, 12(sp)
  mv a2, t0
  lw t0, 16(sp)
  mv a4, t0
  mul a6, a2, a4
  lw t0, 20(sp)
  mv a2, t0
  rem a4, a6, a2
  add a6, s11, a4
  sw a6, 8(sp)
  j if.end37

if.else:
  lw t0, 24(sp)
  mv a4, t0
  lw t0, 28(sp)
  mv s11, t0
  lw t0, 32(sp)
  mv a6, t0
  mul a2, s11, a6
  lw t0, 36(sp)
  mv s11, t0
  div a6, a2, s11
  sub a2, a4, a6
  sw a2, 24(sp)
  lw t0, 24(sp)
  mv a6, t0
  li t1, 0
  blt a6, t1, if.then35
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
  lw t0, 40(sp)
  mv a4, t0
  lw t0, 44(sp)
  mv a6, t0
  lw t0, 48(sp)
  mv a2, t0
  sub s11, a6, a2
  lw t0, 52(sp)
  mv a6, t0
  mul a2, s11, a6
  add s11, a4, a2
  sw s11, 40(sp)
  lw t0, 40(sp)
  mv a2, t0
  li t1, 200
  bgt a2, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 60(sp)
  mv a4, t0
  lw t0, 64(sp)
  mv a2, t0
  mul s11, a4, a2
  lw t0, 68(sp)
  mv a4, t0
  rem a2, s11, a4
  lw t0, 72(sp)
  mv s11, t0
  add a4, a2, s11
  sw a4, 56(sp)
  lw t0, 56(sp)
  mv a4, t0
  li t1, 2
  div s11, a4, t1
  lw t0, 80(sp)
  mv a4, t0
  li t1, 3
  rem a2, a4, t1
  mul a4, s11, a2
  sw a4, 72(sp)
  lw t0, 80(sp)
  mv a4, t0
  li t1, 1
  add a2, a4, t1
  sw a2, 80(sp)
  j while.cond

while.end:
  lw t0, 76(sp)
  mv a4, t0
  lw t0, 72(sp)
  mv a2, t0
  add s11, a4, a2
  mv a0, s11

  addi sp, sp, 0
  li a7, 93
  ecall
