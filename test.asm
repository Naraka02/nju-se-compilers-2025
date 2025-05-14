  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 3
  mv s0, t0
  mv s1, t3
  mv s2, s0
  add s0, s1, s2
  li t1, 3
  bgt s0, t1, if.then
  j if.else

if.then:
  li t0, 0
  mv t3, t0
  j if.end

if.else:
  j if.end

if.end:
  mv s2, t3
  mv a0, s2

  addi sp, sp, 0
  li a7, 93
  ecall
