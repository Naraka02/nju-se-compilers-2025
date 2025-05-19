  .data
x:
  .word 56

  .data
y:
  .word 98

  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  la t0, x
  lw t0, 0(t0)
  mv t3, t0
  mv t2, t3
  la t0, y
  lw t0, 0(t0)
  mv t4, t0
  mv t3, t4
  j while.cond

while.cond:
  mv t4, t3
  li t1, 0
  sub t0, t4, t1
  snez s0, t0
  bnez s0, while.body
  j while.end

while.body:
  mv s1, t2
  mv s2, t3
  slt s3, s2, s1
  bnez s3, if.then
  j if.else

if.then:
  mv s4, t2
  mv s5, t3
  sub s6, s4, s5
  mv t2, s6
  j if.end

if.else:
  mv s7, t3
  mv s8, t2
  sub s9, s7, s8
  mv t3, s9
  j if.end

if.end:
  j while.cond

while.end:
  mv s8, t2
  mv s9, s8
  mv s8, s9
  mv a0, s8

done:
  addi sp, sp, 0
  li a7, 93
  ecall
