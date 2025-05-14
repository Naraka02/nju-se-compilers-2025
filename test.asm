  .text
  .globl main
main:
  addi sp, sp, -64
mainEntry:
  li t0, 0
  mv s0, t0
  li t0, 5
  mv s1, t0
  li t0, 0
  sw t0, 0(sp)
  j while.cond

while.cond:
  mv a2, s0
  mv a3, s1
  blt a2, a3, while.body
  j while.end

while.body:
  li t0, 10
  mv s1, t0
  li t0, 10
  mv a3, t0
  li t0, 10
  mv a2, t0
  li t0, 10
  mv a4, t0
  li t0, 10
  mv a5, t0
  li t0, 10
  mv a6, t0
  li t0, 10
  mv a7, t0
  li t0, 10
  mv s2, t0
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
  mv t3, t0
  li t0, 10
  mv t4, t0
  li t0, 10
  mv t5, t0
  li t0, 10
  mv t6, t0
  li t0, 10
  sw t0, 44(sp)
  li t0, 10
  sw t0, 4(sp)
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
  li t0, 10
  sw t0, 40(sp)
  lw t0, 0(sp)
  mv a1, t0
  sw s1, 48(sp)
  lw t1, 48(sp)
  add s1, a1, t1
  mv a1, a3
  add a3, s1, a1
  mv s1, a2
  add a1, a3, s1
  mv s1, a4
  add a3, a1, s1
  mv s1, a5
  add a1, a3, s1
  mv s1, a6
  add a3, a1, s1
  mv s1, a7
  add a1, a3, s1
  mv s1, s2
  add a3, a1, s1
  mv s1, s3
  add a1, a3, s1
  sw a1, 0(sp)
  lw t0, 0(sp)
  mv s1, t0
  mv a3, s4
  add a1, s1, a3
  mv a3, s5
  add s1, a1, a3
  mv a3, s6
  add a1, s1, a3
  mv a3, s7
  add s1, a1, a3
  mv a3, s8
  add a1, s1, a3
  mv a3, s9
  add s1, a1, a3
  mv a3, s10
  add a1, s1, a3
  mv a3, s11
  add s1, a1, a3
  mv a3, t3
  add a1, s1, a3
  mv a3, t4
  add s1, a1, a3
  sw s1, 0(sp)
  lw t0, 0(sp)
  mv a3, t0
  mv a1, t5
  add s1, a3, a1
  mv a1, t6
  add a3, s1, a1
  lw t0, 44(sp)
  mv a1, t0
  add s1, a3, a1
  lw t0, 4(sp)
  mv a3, t0
  add a1, s1, a3
  lw t0, 8(sp)
  mv s1, t0
  add a3, a1, s1
  lw t0, 12(sp)
  mv a1, t0
  add s1, a3, a1
  lw t0, 16(sp)
  mv a3, t0
  add a1, s1, a3
  lw t0, 20(sp)
  mv s1, t0
  add a3, a1, s1
  lw t0, 24(sp)
  mv a1, t0
  add s1, a3, a1
  lw t0, 28(sp)
  mv a3, t0
  add a1, s1, a3
  sw a1, 0(sp)
  lw t0, 0(sp)
  mv a1, t0
  lw t0, 32(sp)
  mv a3, t0
  add s1, a1, a3
  lw t0, 36(sp)
  mv a1, t0
  add a3, s1, a1
  lw t0, 40(sp)
  mv s1, t0
  add a1, a3, s1
  sw a1, 0(sp)
  mv a1, s0
  li t1, 1
  add s1, a1, t1
  mv s0, s1
  j while.cond

while.end:
  lw t0, 0(sp)
  mv s1, t0
  mv a0, s1

  addi sp, sp, 0
  li a7, 93
  ecall
