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
  mv t4, t0
  mv t3, t4
  la t2, y
  lw t0, 0(t2)
  mv s0, t0
  mv t4, s0
  j while.cond

while.cond:
  mv s0, t4
  li t1, 0
  sub t0, s0, t1
  snez s1, t0
  bnez s1, while.body
  j while.end

while.body:
  mv s2, t3
  mv s3, t4
  slt s4, s3, s2
  bnez s4, if.then
  j if.else

if.then:
  mv s5, t3
  mv s6, t4
  sub s7, s5, s6
  mv t3, s7
  j if.end

if.else:
  mv s8, t4
  mv s9, t3
  sub s10, s8, s9
  mv t4, s10
  j if.end

if.end:
  j while.cond

while.end:
  mv s9, t3
  mv s10, s9
  mv s9, s10
  mv a0, s9
  j done

done:
  addi sp, sp, 0
  li a7, 93
  ecall
