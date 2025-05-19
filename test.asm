  .text
  .globl main
main:
  addi sp, sp, -16
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv t4, t0
  li t0, 3
  mv s0, t0
  li t0, 4
  mv s1, t0
  li t0, 5
  mv s2, t0
  li t0, 6
  mv s3, t0
  li t0, 7
  mv s4, t0
  li t0, 8
  mv s5, t0
  li t0, 9
  mv s6, t0
  li t0, 10
  mv s7, t0
  li t0, 11
  mv s8, t0
  li t0, 12
  mv s9, t0
  li t0, 13
  mv s10, t0
  li t0, 14
  mv s11, t0
  li t0, 15
  mv a0, t0
  li t0, 16
  mv a1, t0
  li t0, 17
  mv a2, t0
  li t0, 18
  mv a3, t0
  li t0, 19
  mv a4, t0
  li t0, 20
  mv a5, t0
  li t0, 21
  mv a6, t0
  li t0, 22
  mv a7, t0
  li t0, 23
  mv t5, t0
  li t0, 24
  sw t0, 4(sp)
  li t0, 25
  sw t0, 0(sp)
  mv t6, t3
  mv t3, t4
  add t4, t6, t3
  mv t3, s0
  add s0, t4, t3
  mv t3, s1
  add s1, s0, t3
  mv t3, s2
  add s2, s1, t3
  mv t3, s3
  add s3, s2, t3
  mv t3, s4
  add s4, s3, t3
  mv t3, s5
  add s5, s4, t3
  mv t3, s6
  add s6, s5, t3
  mv t3, s7
  add s7, s6, t3
  mv t3, s8
  add s8, s7, t3
  mv t3, s9
  add s9, s8, t3
  mv t3, s10
  add s10, s9, t3
  mv t3, s11
  add s11, s10, t3
  mv t3, a0
  add a0, s11, t3
  mv t3, a1
  add a1, a0, t3
  mv t3, a2
  add a2, a1, t3
  mv t3, a3
  add a3, a2, t3
  mv t3, a4
  add a4, a3, t3
  mv t3, a5
  add a5, a4, t3
  mv t3, a6
  add a6, a5, t3
  mv t3, a7
  add a7, a6, t3
  mv t3, t5
  add t5, a7, t3
  lw t0, 4(sp)
  mv t3, t0
  add a7, t5, t3
  lw t0, 0(sp)
  mv t3, t0
  add t5, a7, t3
  mv a0, t5

done:
  addi sp, sp, 16
  li a7, 93
  ecall
