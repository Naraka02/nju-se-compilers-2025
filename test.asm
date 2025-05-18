  .data
x:
  .word 56

  .data
y:
  .word 98

  .text
  .globl main
main:
  addi sp, sp, -48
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
  la t2, a5
  sw t3, 0(t2)
  la t2, a6
  sw t5, 0(t2)
  la t2, a5
  lw t0, 0(t2)
  la t2, a6
  lw t1, 0(t2)
  sub a7, t0, t1
  la t2, a7
  lw t0, 0(t2)
  mv t3, t0
  j if.end

if.else:
  mv t4, t5
  mv t6, t3
  sub a0, t4, t6
  mv t5, a0
  j if.end

if.end:
  j while.cond

while.end:
  mv a3, t3
  mv a2, a3
  la t2, a5
  sw a2, 0(t2)
  la a0, a5
  lw a0, 0(a0)

done:
  addi sp, sp, 48
  li a7, 93
  ecall
