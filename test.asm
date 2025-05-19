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
  mv s7, s0
  li t1, -1
  sub t0, s7, t1
  seqz s8, t0
  bnez s8, if.then
  j if.else

if.then:
  mv s9, s1
  li t0, 3
  add s10, t0, s9
  mv s1, s10
  j if.end12

if.else:
  mv s11, s0
  li t1, -2
  sub t0, s11, t1
  seqz a0, t0
  bnez a0, if.then8
  j if.else11

if.then8:
  mv a1, s1
  li t1, 1
  sub a2, a1, t1
  mv s1, a2
  j if.end

if.else11:
  li t0, 0
  mv s1, t0
  j if.end

if.end:
  j if.end12

if.end12:
  mv a3, s1
  li t1, 0
  sub t0, a3, t1
  seqz a4, t0
  bnez a4, if.then15
  j if.else16

if.then15:
  li t0, 5
  mv s2, t0
  j if.end17

if.else16:
  j if.end17

if.end17:
  mv a5, s2
  li t1, 1
  add a6, a5, t1
  mv s2, a6
  j while.cond

while.end:
  mv a6, s0
  mv s0, s1
  add s1, a6, s0
  mv a0, s1

done:
  addi sp, sp, 0
  li a7, 93
  ecall
