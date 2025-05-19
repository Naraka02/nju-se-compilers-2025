  .text
  .globl main
main:
  addi sp, sp, -16
mainEntry:
  li t0, 6
  mv t2, t0
  li t0, 0
  sw t0, 0(sp)
  li t0, 0
  mv t4, t0
  j while.cond

while.cond:
  mv s0, t4
  mv s1, t2
  slt s2, s0, s1
  bnez s2, while.body
  j while.end23

while.body:
  mv s4, t4
  mv s3, s4
  j while.cond3

while.cond3:
  mv s5, s3
  mv s6, t2
  slt s7, s5, s6
  bnez s7, while.body7
  j while.end

while.body7:
  mv s8, s3
  mv s9, t2
  li t1, 1
  sub s10, s9, t1
  sub t0, s8, s10
  seqz s11, t0
  bnez s11, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  mv a0, s3
  li t1, 2
  rem a1, a0, t1
  li t1, 0
  sub t0, a1, t1
  seqz a2, t0
  bnez a2, if.then13
  j if.else15

if.then13:
  mv a3, s3
  li t1, 1
  add a4, a3, t1
  mv s3, a4
  j while.cond3

if.else15:
  j if.end16

if.end16:
  lw t0, 0(sp)
  mv a5, t0
  li t1, 1
  add a6, a5, t1
  sw a6, 0(sp)
  mv a7, s3
  li t1, 1
  add t5, a7, t1
  mv s3, t5
  j while.cond3

while.end:
  mv t6, t4
  li t1, 1
  add t3, t6, t1
  mv t4, t3
  j while.cond

while.end23:
  lw t0, 0(sp)
  mv t3, t0
  mv a0, t3

done:
  addi sp, sp, 16
  li a7, 93
  ecall
