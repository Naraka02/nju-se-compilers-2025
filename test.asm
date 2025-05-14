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
  mv a2, t0
  mv s1, a2
  j null
  ; Unknown opcode 2, operand 1
while.cond:
  mv a2, s1
  ; Unknown opcode 42, operand 2
  j a3
  ; Unknown opcode 2, operand 3
while.body:
  mv a2, s0
  mv a3, s1
  ; Unknown opcode 42, operand 2
  j a4
  ; Unknown opcode 2, operand 3
if.then:
  mv a4, s0
  mv a3, s1
  sub a2, a4, a3
  mv s0, a2
  j null
  ; Unknown opcode 2, operand 1
if.else:
  mv a2, s1
  mv a3, s0
  sub a4, a2, a3
  mv s1, a4
  j null
  ; Unknown opcode 2, operand 1
if.end:
  j null
  ; Unknown opcode 2, operand 1
while.end:
  mv a3, s0
  mv s1, a3
  mv a3, s1
  mv a0, a3
  addi sp, sp, 0
  li a7, 93
  ecall
