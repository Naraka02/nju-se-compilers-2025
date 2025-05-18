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
  la t2, x
  lw t0, 0(t2)
  mv s0, t0
  mv t4, s0
  la t2, y
  lw t0, 0(t2)
  mv s1, t0
  mv s0, s1
  j while.cond

while.cond:
  mv s1, s0
  li t1, 0
  sub t0, s1, t1
  snez s2, t0
  bnez s2, while.body
  j while.end

while.body:
  mv s3, t4
  mv s4, s0
  sgt s5, s3, s4
  bnez s5, if.then
  j if.else

if.then:
  mv s6, t4
  mv s7, s0
  sub s8, s6, s7
  mv t4, s8
  j if.end

if.else:
  mv s9, s0
  mv s10, t4
  sub s11, s9, s10
  mv s0, s11
  j if.end

if.end:
  j while.cond

while.end:
  mv s10, t4
  mv s11, s10
  mv s10, s11
  mv a0, s10

done:
  addi sp, sp, 0
  li a7, 93
  ecall
