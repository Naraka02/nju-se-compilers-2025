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
  add s3, s1, s2
  li t1, 3
  bgt s3, t1, if.then
  j if.else

if.then:
  mv s2, t3
  mv s3, s0
  add s0, s2, s3
  mv t3, s0
  j if.end

if.else:
  j if.end

if.end:
  mv s0, t3
  mv a0, s0

  addi sp, sp, 0
  li a7, 93
  ecall
