  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 6
  mv s0, t0
  li t0, 0
  mv s1, t0
  li t0, 0
  mv a1, t0
  j while.cond

while.cond:
  mv a2, a1
  mv a3, s0
  blt a2, a3, while.body
  j while.end23

while.body:
  mv a3, a1
  mv a4, a3
  j while.cond3

while.cond3:
  mv a3, a4
  mv a2, s0
  blt a3, a2, while.body7
  j while.end

while.body7:
  mv a5, a4
  mv a2, s0
  li t1, 1
  sub s0, a2, t1
  beq a5, s0, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  mv a2, a4
  li t1, 2
  rem s0, a2, t1
  li t1, 0
  beq s0, t1, if.then13
  j if.else15

if.then13:
  mv s0, a4
  li t1, 1
  add a2, s0, t1
  mv a4, a2
  j while.cond3

if.else15:
  j if.end16

if.end16:
  mv s0, s1
  li t1, 1
  add a2, s0, t1
  mv s1, a2
  mv s0, a4
  li t1, 1
  add a2, s0, t1
  mv a4, a2
  j while.cond3

while.end:
  mv a2, a1
  li t1, 1
  add a4, a2, t1
  mv a1, a4
  j while.cond

while.end23:
  mv a4, s1
  mv a0, a4

  addi sp, sp, 0
  li a7, 93
  ecall
