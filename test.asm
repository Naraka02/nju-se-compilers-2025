  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 4
  mv t4, t0
  li t0, 5
  mv s0, t0
  li t0, 6
  mv s1, t0
  li t0, 7
  mv s2, t0
  j while.cond

while.cond:
  mv s3, s2
  li t1, 20
  slt s4, s3, t1
  bnez s4, while.body
  j while.end

while.body:
  mv s5, s2
  mv s6, t4
  mv s7, s0
  add s8, s6, s7
  mul s9, s5, s8
  mv s10, s1
  div s11, s9, s10
  mv s2, s11
  j while.cond

while.end:
  mv s11, t4
  mv t4, s0
  add s0, s11, t4
  mv t4, s1
  add s1, s0, t4
  mv t4, s2
  add s2, s1, t4
  mv a0, s2

done:
  addi sp, sp, 0
  li a7, 93
  ecall
