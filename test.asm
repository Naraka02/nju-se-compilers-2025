  .text
  .globl main
main:
  addi sp, sp, -48
mainEntry:
  li t0, 0
  sw t0, 4(sp)
  li t0, 5
  mv t4, t0
  li t0, 0
  sw t0, 0(sp)
  j while.cond

while.cond:
  lw t0, 4(sp)
  mv s1, t0
  mv s2, t4
  blt s1, s2, while.body
  j while.end

while.body:
  li t0, 10
  mv t4, t0
  li t0, 10
  mv s2, t0
  li t0, 10
  mv s1, t0
  li t0, 10
  mv s3, t0
  li t0, 10
  mv s4, t0
  li t0, 10
  mv s5, t0
  li t0, 10
  mv s6, t0
  li t0, 10
  mv s7, t0
  li t0, 10
  mv s8, t0
  li t0, 10
  mv s9, t0
  li t0, 10
  mv s10, t0
  li t0, 10
  mv s11, t0
  li t0, 10
  mv a0, t0
  li t0, 10
  mv a1, t0
  li t0, 10
  mv a2, t0
  li t0, 10
  mv a3, t0
  li t0, 10
  mv a4, t0
  li t0, 10
  mv a5, t0
  li t0, 10
  mv a6, t0
  li t0, 10
  mv a7, t0
  li t0, 10
  mv t5, t0
  li t0, 10
  mv t6, t0
  li t0, 10
  sw t0, 44(sp)
  li t0, 10
  sw t0, 40(sp)
  li t0, 10
  sw t0, 8(sp)
  li t0, 10
  sw t0, 12(sp)
  li t0, 10
  sw t0, 16(sp)
  li t0, 10
  sw t0, 20(sp)
  li t0, 10
  sw t0, 24(sp)
  li t0, 10
  sw t0, 28(sp)
  li t0, 10
  sw t0, 32(sp)
  li t0, 10
  sw t0, 36(sp)
  lw t0, 0(sp)
  mv t3, t0
  mv s0, t4
  add t4, t3, s0
  mv s0, s2
  add s2, t4, s0
  mv s0, s1
  add s1, s2, s0
  mv s0, s3
  add s3, s1, s0
  mv s0, s4
  add s4, s3, s0
  mv s0, s5
  add s5, s4, s0
  mv s0, s6
  add s6, s5, s0
  mv s0, s7
  add s7, s6, s0
  mv s0, s8
  add s8, s7, s0
  sw s8, 0(sp)
  lw t0, 0(sp)
  mv s8, t0
  mv s0, s9
  add s9, s8, s0
  mv s0, s10
  add s10, s9, s0
  mv s0, s11
  add s11, s10, s0
  mv s0, a0
  add a0, s11, s0
  mv s0, a1
  add a1, a0, s0
  mv s0, a2
  add a2, a1, s0
  mv s0, a3
  add a3, a2, s0
  mv s0, a4
  add a4, a3, s0
  mv s0, a5
  add a5, a4, s0
  mv s0, a6
  add a6, a5, s0
  sw a6, 0(sp)
  lw t0, 0(sp)
  mv a6, t0
  mv s0, a7
  add a7, a6, s0
  mv s0, t5
  add t5, a7, s0
  mv s0, t6
  add t6, t5, s0
  lw t0, 44(sp)
  mv s0, t0
  add t5, t6, s0
  lw t0, 40(sp)
  mv s0, t0
  add t6, t5, s0
  lw t0, 8(sp)
  mv s0, t0
  add t5, t6, s0
  lw t0, 12(sp)
  mv s0, t0
  add t6, t5, s0
  lw t0, 16(sp)
  mv s0, t0
  add t5, t6, s0
  lw t0, 20(sp)
  mv s0, t0
  add t6, t5, s0
  lw t0, 24(sp)
  mv s0, t0
  add t5, t6, s0
  sw t5, 0(sp)
  lw t0, 0(sp)
  mv t5, t0
  lw t0, 28(sp)
  mv s0, t0
  add t6, t5, s0
  lw t0, 32(sp)
  mv s0, t0
  add t5, t6, s0
  lw t0, 36(sp)
  mv s0, t0
  add t6, t5, s0
  sw t6, 0(sp)
  lw t0, 4(sp)
  mv t6, t0
  li t1, 1
  add s0, t6, t1
  sw s0, 4(sp)
  j while.cond

while.end:
  lw t0, 0(sp)
  mv s0, t0
  mv a0, s0

  addi sp, sp, 48
  li a7, 93
  ecall
