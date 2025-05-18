  .text
  .globl main
main:
  addi sp, sp, -16
mainEntry:
  li t0, 6
  mv t4, t0
  li t0, 0
  sw t0, 0(sp)
  li t0, 0
  mv s1, t0
  j while.cond

while.cond:
  mv s2, s1
  mv s3, t4
  slt s4, s2, s3
  bnez s4, while.body
  j while.end23

while.body:
  mv s6, s1
  mv s5, s6
  j while.cond3

while.cond3:
  mv s7, s5
  mv s8, t4
  slt s9, s7, s8
  bnez s9, while.body7
  j while.end

while.body7:
  mv s10, s5
  mv s11, t4
  li t1, 1
  sub a0, s11, t1
  sub t3, s10, a0
  seqz a1, t3, t3
  bnez a1, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  mv a2, s5
  li t1, 2
  rem a3, a2, t1
  li t1, 0
  sub t3, a3, t1
  seqz a4, t3, t3
  bnez a4, if.then13
  j if.else15

if.then13:
  mv a5, s5
  li t1, 1
  add a6, a5, t1
  mv s5, a6
  j while.cond3

if.else15:
  j if.end16

if.end16:
  lw t0, 0(sp)
  mv a7, t0
  li t1, 1
  add t5, a7, t1
  sw t5, 0(sp)
  mv t6, s5
  li t1, 1
  add s0, t6, t1
  mv s5, s0
  j while.cond3

while.end:
  sw s1, 4(sp)
  lw t0, 4(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 8(sp)
  lw t0, 8(sp)
  mv s1, t0
  j while.cond

while.end23:
  lw t0, 0(sp)
  mv s0, t0
  mv a0, s0

done:
  addi sp, sp, 16
  li a7, 93
  ecall
