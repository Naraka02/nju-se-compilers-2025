  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 15
  mv t2, t0
  li t0, 3
  mv t3, t0
  mv s0, t2
  mv s1, t3
  add s2, s0, s1
  mv t4, s2
  mv s1, t2
  mv s0, t3
  sub s3, s1, s0
  mv s2, s3
  mv s0, t2
  mv s1, t3
  mul s4, s0, s1
  mv s3, s4
  mv s1, t2
  mv s0, t3
  div s5, s1, s0
  mv s4, s5
  mv s4, t2
  mv s0, t3
  rem s1, s4, s0
  mv s5, s1
  li t0, 0
  mv s1, t0
  mv s5, t2
  mv t2, t3
  slt t3, t2, s5
  bnez t3, if.then
  j if.else

if.then:
  li t0, 1
  mv s1, t0
  j if.end

if.else:
  li t0, -1
  mv s1, t0
  j if.end

if.end:
  li t0, 0
  mv t3, t0
  li t0, 0
  mv t2, t0
  j while.cond

while.cond:
  mv s5, t2
  li t1, 5
  slt s0, s5, t1
  bnez s0, while.body
  j while.end

while.body:
  mv s4, t3
  mv s6, t2
  add s7, s4, s6
  mv t3, s7
  mv s8, t2
  li t1, 1
  add s9, s8, t1
  mv t2, s9
  j while.cond

while.end:
  li t0, 0
  mv s9, t0
  mv s8, t4
  mv s9, s8
  mv s7, s9
  mv s8, s7
  mv s7, t4
  li t1, 18
  sub t4, s7, t1
  mv s7, s2
  li t1, 12
  sub s2, s7, t1
  add s7, t4, s2
  mv s2, s3
  li t1, 45
  sub s3, s2, t1
  add s2, s7, s3
  mv s3, t3
  li t1, 10
  sub t3, s3, t1
  add s3, s2, t3
  mv t3, s1
  li t1, 1
  sub s1, t3, t1
  add t3, s3, s1
  mv a0, t3

done:
  addi sp, sp, 0
  li a7, 93
  ecall
