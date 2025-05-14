  .text
  .globl main
main:
  addi sp, sp, -64
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv s1, t0
  li t0, 3
  mv s2, t0
  li t0, 4
  mv s3, t0
  li t0, 5
  mv s4, t0
  li t0, 6
  mv s5, t0
  li t0, 7
  mv s6, t0
  li t0, 8
  mv s7, t0
  li t0, 9
  mv s8, t0
  li t0, 10
  mv s9, t0
  li t0, 11
  mv s10, t0
  li t0, 12
  mv s11, t0
  li t0, 13
  mv a1, t0
  li t0, 14
  mv a2, t0
  li t0, 15
  mv a3, t0
  li t0, 16
  mv a4, t0
  li t0, 17
  mv a5, t0
  li t0, 18
  sw t0, 0(sp)
  li t0, 19
  sw t0, 40(sp)
  li t0, 20
  sw t0, 4(sp)
  li t0, 21
  sw t0, 8(sp)
  li t0, 22
  sw t0, 12(sp)
  li t0, 23
  sw t0, 16(sp)
  li t0, 24
  sw t0, 20(sp)
  li t0, 25
  sw t0, 24(sp)
  li t0, 26
  sw t0, 28(sp)
  li t0, 0
  sw t0, 36(sp)
  j while.cond

while.cond:
  lw t0, 36(sp)
  mv a6, t0
  li t1, 8
  blt a6, t1, while.body
  j while.end

while.body:
  sw t3, 48(sp)
  mv t3, s1
  lw t0, 48(sp)
  mul a6, t0, t3
  mv s1, s2
  mv t3, s3
  rem s2, s1, t3
  add t3, a6, s2
  mv s2, s4
  mv a6, s5
  div s4, s2, a6
  sub a6, t3, s4
  sw a6, 32(sp)
  lw t0, 32(sp)
  mv s4, t0
  li t1, 50
  bgt s4, t1, if.then
  j if.else38

if.then:
  lw t0, 32(sp)
  mv t3, t0
  mv s4, s6
  mv s6, s7
  add s7, s4, s6
  mul s4, t3, s7
  mv s7, s8
  div t3, s4, s7
  sw t3, 32(sp)
  lw t0, 32(sp)
  mv s7, t0
  li t1, 100
  blt s7, t1, if.then18
  j if.else

if.then18:
  mv s4, s9
  mv s7, s10
  mv s10, s11
  mul s11, s7, s10
  mv s7, a1
  rem s10, s11, s7
  add s7, s4, s10
  mv s9, s7
  j if.end37

if.else:
  mv s7, a2
  mv s4, a3
  mv s9, a4
  mul a3, s4, s9
  mv s9, a5
  div s4, a3, s9
  sub s9, s7, s4
  mv a2, s9
  mv s4, a2
  li t1, 0
  blt s4, t1, if.then35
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
  lw t0, 0(sp)
  mv a2, t0
  lw t0, 40(sp)
  mv s4, t0
  lw t0, 4(sp)
  mv s9, t0
  sub s7, s4, s9
  lw t0, 8(sp)
  mv s4, t0
  mul s9, s7, s4
  add s7, a2, s9
  sw s7, 0(sp)
  lw t0, 0(sp)
  mv s9, t0
  li t1, 200
  bgt s9, t1, if.then48
  j if.else49

if.then48:
  j while.cond

if.else49:
  j if.end50

if.end50:
  j if.end51

if.end51:
  lw t0, 16(sp)
  mv a2, t0
  lw t0, 20(sp)
  mv s9, t0
  mul s7, a2, s9
  lw t0, 24(sp)
  mv a2, t0
  rem s9, s7, a2
  lw t0, 28(sp)
  mv s7, t0
  add a2, s9, s7
  sw a2, 12(sp)
  lw t0, 12(sp)
  mv a2, t0
  li t1, 2
  div s7, a2, t1
  lw t0, 36(sp)
  mv a2, t0
  li t1, 3
  rem s9, a2, t1
  mul a2, s7, s9
  sw a2, 28(sp)
  lw t0, 36(sp)
  mv a2, t0
  li t1, 1
  add s9, a2, t1
  sw s9, 36(sp)
  j while.cond

while.end:
  lw t0, 32(sp)
  mv a2, t0
  lw t0, 28(sp)
  mv s9, t0
  add s7, a2, s9
  mv a0, s7

  addi sp, sp, 0
  li a7, 93
  ecall
