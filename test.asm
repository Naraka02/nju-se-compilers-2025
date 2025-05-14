  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 6
  mv t3, t0
  li t0, 0
  mv s1, t0
  li t0, 0
  mv s0, t0
  j while.cond

while.cond:
  mv s3, s0
  mv s4, t3
  blt s3, s4, while.body
  j while.end23

while.body:
  mv s4, s0
  mv s2, s4
  j while.cond3

while.cond3:
  mv s4, s2
  mv s3, t3
  blt s4, s3, while.body7
  j while.end

while.body7:
  mv s3, s2
  mv s4, t3
  li t1, 1
  sub t3, s4, t1
  beq s3, t3, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  mv t3, s2
  li t1, 2
  rem s3, t3, t1
  li t1, 0
  beq s3, t1, if.then13
  j if.else15

if.then13:
  mv s3, s2
  li t1, 1
  add t3, s3, t1
  mv s2, t3
  j while.cond3

if.else15:
  j if.end16

if.end16:
  mv t3, s1
  li t1, 1
  add s3, t3, t1
  mv s1, s3
  mv s3, s2
  li t1, 1
  add t3, s3, t1
  mv s2, t3
  j while.cond3

while.end:
  mv t3, s0
  li t1, 1
  add s2, t3, t1
  mv s0, s2
  j while.cond

while.end23:
  mv s2, s1
  mv a0, s2

  addi sp, sp, 0
  li a7, 93
  ecall
