  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 15
  mv t4, t0
  li t0, 3
  mv s0, t0
  mv s2, t4
  mv s3, s0
  add s4, s2, s3
  mv s1, s4
  mv s3, t4
  mv s2, s0
  sub s5, s3, s2
  mv s4, s5
  mv s2, t4
  mv s3, s0
  mul s6, s2, s3
  mv s5, s6
  mv s3, t4
  mv s2, s0
  div s7, s3, s2
  mv s6, s7
  mv s6, t4
  mv s2, s0
  rem s3, s6, s2
  mv s7, s3
  li t0, 0
  mv s3, t0
  mv s7, t4
  mv t4, s0
  slt s0, t4, s7
  bnez s0, if.then
  j if.else

if.then:
  li t0, 1
  mv s3, t0
  j if.end

if.else:
  li t0, -1
  mv s3, t0
  j if.end

if.end:
  li t0, 0
  mv s0, t0
  li t0, 0
  mv t4, t0
  j while.cond

while.cond:
  mv s7, t4
  li t1, 5
  slt s2, s7, t1
  bnez s2, while.body
  j while.end

while.body:
  mv s6, s0
  mv s8, t4
  add s9, s6, s8
  mv s0, s9
  mv s10, t4
  li t1, 1
  add s11, s10, t1
  mv t4, s11
  j while.cond

while.end:
  li t0, 0
  mv s11, t0
  mv s10, s1
  mv s11, s10
  mv s9, s11
  mv s10, s9
  mv s9, s1
  li t1, 18
  sub s1, s9, t1
  mv s9, s4
  li t1, 12
  sub s4, s9, t1
  add s9, s1, s4
  mv s4, s5
  li t1, 45
  sub s5, s4, t1
  add s4, s9, s5
  mv s5, s0
  li t1, 10
  sub s0, s5, t1
  add s5, s4, s0
  mv s0, s3
  li t1, 1
  sub s3, s0, t1
  add s0, s5, s3
  mv a0, s0

done:
  addi sp, sp, 0
  li a7, 93
  ecall
