  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 15
  mv s0, t0
  li t0, 3
  mv s1, t0
  mv a2, s0
  mv a3, s1
  add a4, a2, a3
  mv a1, a4
  mv a3, s0
  mv a2, s1
  sub a5, a3, a2
  mv a4, a5
  mv a2, s0
  mv a3, s1
  mul a6, a2, a3
  mv a5, a6
  mv a3, s0
  mv a2, s1
  div a7, a3, a2
  mv a6, a7
  mv a2, s0
  mv a7, s1
  rem a3, a2, a7
  mv a6, a3
  li t0, 0
  mv a6, t0
  mv a7, s0
  mv a3, s1
  bgt a7, a3, if.then
  j if.else

if.then:
  li t0, 1
  mv a6, t0
  j if.end

if.else:
  la t2, 4294967295
  lw t0, 0(t2)
  mv a6, t0
  j if.end

if.end:
  li t0, 0
  mv a3, t0
  li t0, 0
  mv a7, t0
  j while.cond

while.cond:
  mv s0, a7
  li t1, 5
  blt s0, t1, while.body
  j while.end

while.body:
  mv s0, a3
  mv s1, a7
  add a2, s0, s1
  mv a3, a2
  mv a2, a7
  li t1, 1
  add s1, a2, t1
  mv a7, s1
  j while.cond

while.end:
  li t0, 0
  mv s1, t0
  mv a7, a1
  mv s1, a7
  mv a2, s1
  mv a7, a2
  mv a2, a1
  li t1, 18
  sub a7, a2, t1
  mv a1, a4
  li t1, 12
  sub a2, a1, t1
  add a4, a7, a2
  mv a2, a5
  li t1, 45
  sub a7, a2, t1
  add a5, a4, a7
  mv a7, a3
  li t1, 10
  sub a4, a7, t1
  add a3, a5, a4
  mv a4, a6
  li t1, 1
  sub a5, a4, t1
  add a6, a3, a5
  mv a0, a6

  addi sp, sp, 0
  li a7, 93
  ecall
