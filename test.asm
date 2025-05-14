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
  mv s0, s1
  add s1, a4, s0
  mul a4, a3, s1
  mv s1, a1
  div a3, a4, s1
  mv a2, a3
  j while.cond

while.end:
  mv s1, a2
  mv a0, s1

  addi sp, sp, 0
  li a7, 93
  ecall
