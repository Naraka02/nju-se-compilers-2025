  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 4
  mv s0, t0
  li t0, 5
  mv s1, t0
  li t0, 6
  mv a1, t0
  li t0, 7
  mv a2, t0
  j while.cond

while.cond:
  mv a3, a2
  li t1, 20
  blt a3, t1, while.body
  j while.end

while.body:
  mv a3, a2
  mv a4, s0
  mv a5, s1
  add a6, a4, a5
  mul a4, a3, a6
  mv a6, a1
  div a3, a4, a6
  mv a2, a3
  j while.cond

while.end:
  mv a3, s0
  mv a6, s1
  add s0, a3, a6
  mv a6, a1
  add a3, s0, a6
  mv a6, a2
  add s0, a3, a6
  mv a0, s0

  addi sp, sp, 0
  li a7, 93
  ecall
