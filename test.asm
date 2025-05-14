  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 1
  mv t3, t0
  mv s0, t3
  li t1, 0
  bne s0, t1, if.then
  j if.else

if.then:
  mv s1, t3
  ; Unknown opcode 25, operand 2
  mv t3, s0
  j if.end

if.else:
  j if.end

if.end:
  mv s0, t3
  mv a0, s0

  addi sp, sp, 0
  li a7, 93
  ecall
