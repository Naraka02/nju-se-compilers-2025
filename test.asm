  .data
a:
  .word 1

  .data
b:
  .word 0

  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  ; Unknown opcode 26, operand 1
  li 3, t0
  mv t0, t1
  ; Unknown opcode 28, operand 2
  ; Unknown opcode 27, operand 1
  ; Unknown opcode 27, operand 1
  add s1, t2, s0
  add a0, s1, 1
  sw b, a0
  ; Unknown opcode 28, operand 2
  ; Unknown opcode 26, operand 1
  li 10, t0
  mv t0, a1
  ; Unknown opcode 28, operand 2
  ; Unknown opcode 27, operand 1
  ; Unknown opcode 27, operand 1
  add a4, a2, a3
  ; Unknown opcode 27, operand 1
  add a6, a4, a5
  ; Unknown opcode 27, operand 1
  add s2, a6, a7
  li a0, s2
  addi sp, sp, 0
  li a7, 93
  ecall
