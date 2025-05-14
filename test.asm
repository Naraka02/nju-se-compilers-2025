  .data
g1:
  .word 3

  .data
g2:
  .word 7

  .data
g3:
  .word 11

  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  la t2, g1
  lw s0, 0(t2)
  li t1, 2
  mul s0, s0, t1
  mv s0, s1
  mv s0, s1
  la t2, g2
  lw s0, 0(t2)
  ; Unknown opcode 18, operand 2
  add s0, s0, a1
  mv s0, s1
  mv s0, s1
  la t2, g3
  lw a1, 0(t2)
  li t1, 8
  sub a1, a1, t1
  mul s0, s0, a1
  mv s0, s1
  mv a1, s1
  ; Unknown opcode 15, operand 2
  la t2, g2
  lw a1, 0(t2)
  add s0, s0, a1
  mv s0, a1
  mv s0, a1
  li t1, 4
  mul s0, s0, t1
  mv s0, a2
  mv s0, a2
  la t2, g1
  lw s0, 0(t2)
  li t1, 15
  add a3, s0, t1
  sub s0, s0, a3
  mv s0, a2
  la t2, g2
  lw a3, 0(t2)
  li t1, 1
  add a3, a3, t1
  mv s0, a2
  ; Unknown opcode 18, operand 2
  mul a3, a3, s0
  mv a3, s0
  mv a4, s0
  mv a3, a1
  la t2, g3
  lw a3, 0(t2)
  li t1, 2
  mul a4, a3, t1
  ; Unknown opcode 18, operand 2
  li t1, 2
  mul a3, a3, t1
  add a4, a4, a3
  mv a4, s0
  mv a4, s0
  la t2, g1
  lw a3, 0(t2)
  li t1, 1
  add a3, a3, t1
  ; Unknown opcode 15, operand 2
  mv a4, s0
  mv s0, s1
  mv s1, s0
  ; Unknown opcode 18, operand 2
  li t1, 2
  mul s1, s1, t1
  mul a2, s0, s1
  mv s1, a2
  mul s1, a2, s1
  mv s1, a1
  la t2, g2
  lw a1, 0(t2)
  li t1, 5
  mul a1, a1, t1
  add a1, s1, a1
  sub s1, s1, a1
  mv a0, s1
  addi sp, sp, 0
  li a7, 93
  ecall
