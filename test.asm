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
  mv t6, t0
  mv t5, t6
  j while.cond

while.cond:
  mv a0, t5
  li t1, 0
  bne a0, t1, while.body
  j while.end

while.body:
  mv a2, t3
  mv a3, t5
  bgt a2, a3, if.then
  j if.else

if.then:
  mv a5, t3
  mv a6, t5
  sub a7, a5, a6
  mv t3, a7
  j if.end

if.else:
  mv s3, t5
  mv s4, t3
  sub s5, s3, s4
  mv t5, s5
  j if.end

if.end:
  j while.cond

while.end:
  mv s6, t3
  mv s11, s6
  mv s10, s11
  mv a0, s10

done:
  addi sp, sp, 0
  li a7, 93
  ecall
