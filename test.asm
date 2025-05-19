  .data
a:
  .word 0

  .text
  .globl main
main:
  addi sp, sp, -16
mainEntry:
  li t0, 1
  sw t0, 0(sp)
  la t2, a
  lw t0, 0(t2)
  sw t0, 4(sp)
  lw a0, 4(sp)

done:
  addi sp, sp, 16
  li a7, 93
  ecall
