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
  ; Unknown opcode 42, operand 2
  beq a2, while.end, while.body
while.body:
  mv a1, s0
  mv a2, s1
  ; Unknown opcode 42, operand 2
  beq a3, if.else, if.then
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
