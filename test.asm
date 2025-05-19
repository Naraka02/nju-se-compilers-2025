  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 5
  mv t4, t0
  li t0, 10
  mv t4, t0
  li t0, 0
  mv s0, t0
  li t0, 1
  mv s1, t0
  li t0, 0
  mv s2, t0
  j while.cond

while.cond:
  mv s3, s2
  li t1, 5
  slt s4, s3, t1
  bnez s4, while.body
  j while.end

while.body:
  mv s5, s0
  mv s6, t4
  sub s7, s5, s6
  mv s0, s7
  mv s8, s0
  li t1, -1
  sub t0, s8, t1
  seqz s9, t0
  bnez s9, if.then
  j if.else

if.then:
  mv s10, s1
  li t0, 3
  add s11, t0, s10
  mv s1, s11
  j if.end12

if.else:
  mv a0, s0
  li t1, -2
  sub t0, a0, t1
  seqz a1, t0
  bnez a1, if.then8
  j if.else11

if.then8:
  mv a2, s1
  li t1, 1
  sub a3, a2, t1
  mv s1, a3
  j if.end

if.else11:
  li t0, 0
  mv s1, t0
  j if.end

if.end:
  j if.end12

if.end12:
  mv a4, s1
  li t1, 0
  sub t0, a4, t1
  seqz a5, t0
  bnez a5, if.then15
  j if.else16

if.then15:
  li t0, 5
  mv s2, t0
  j if.end17

if.else16:
  j if.end17

if.end17:
  mv a6, s2
  li t1, 1
  add a7, a6, t1
  mv s2, a7
  j while.cond

while.end:
  mv a7, s0
  mv s0, s1
  add s1, a7, s0
  mv a0, s1

done:
  addi sp, sp, 0
  li a7, 93
  ecall
