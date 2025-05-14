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
  mv s1, t0
  mv s0, s1
  la t2, y
  lw t0, 0(t2)
  mv a1, t0
  mv s1, a1
  j while.cond
while.cond:
  mv a1, s1
  la t2, while.end
  lw t0, 0(t2)
  la t2, while.body
  lw t1, 0(t2)
  bne t0, t1, a1
  j 0
while.body:
  mv a1, s0
  mv a2, s1
  la t2, if.else
  lw t0, 0(t2)
  la t2, if.then
  lw t1, 0(t2)
  bgt t0, t1, a1
  j a2
if.then:
  mv a3, s0
  mv a2, s1
  sub a1, a3, a2
  mv s0, a1
  j if.end
if.else:
  mv a1, s1
  mv a2, s0
  sub a3, a1, a2
  mv s1, a3
  j if.end
if.end:
  j while.cond
while.end:
  mv a2, s0
  mv s1, a2
  mv a2, s1
  mv a0, a2
  addi sp, sp, 0
  li a7, 93
  ecall
