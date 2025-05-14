  .text
  .globl main
main:
  addi sp, sp, -32
mainEntry:
  li t0, 1
  mv s0, t0
  li t0, 2
  mv s1, t0
  li t0, 3
  mv a1, t0
  li t0, 4
  mv a2, t0
  li t0, 5
  mv a3, t0
  li t0, 6
  mv a4, t0
  li t0, 7
  mv a5, t0
  li t0, 8
  mv a5, t0
  li t0, 9
  mv a5, t0
  li t0, 10
  mv a6, t0
  li t0, 11
  mv a7, t0
  li t0, 12
  mv s2, t0
  li t0, 13
  mv s3, t0
  li t0, 14
  mv s4, t0
  li t0, 15
  mv s5, t0
  li t0, 16
  mv s6, t0
  li t0, 17
  mv s7, t0
  li t0, 18
  mv s8, t0
  li t0, 19
  mv s9, t0
  li t0, 20
  mv s10, t0
  li t0, 21
  mv s11, t0
  li t0, 22
  sw t0, 12(sp)
  li t0, 23
  mv t4, t0
  li t0, 24
  mv t5, t0
  li t0, 25
  mv t6, t0
  li t0, 26
  sw t0, 0(sp)
  li t0, 0
  sw t0, 8(sp)
  j while.cond

while.cond:
  lw t0, 8(sp)
  mv t3, t0
  li t1, 8
  blt t3, t1, while.body
  j while.end

while.body:
  sw s0, 20(sp)
  mv s0, s1
  lw t0, 20(sp)
  mul t3, t0, s0
  mv s1, a1
  mv s0, a2
  rem a1, s1, s0
  add s0, t3, a1
  mv a1, a3
  mv t3, a4
  div a3, a1, t3
  sub t3, s0, a3
  sw t3, 4(sp)
  lw t0, 4(sp)
  mv a3, t0
  li t1, 50
  bgt a3, t1, if.then
  j if.else35

if.then:
  lw t0, 4(sp)
  mv s0, t0
  li t1, 15
  mul a3, s0, t1
  mv s0, a5
  div a5, a3, s0
  sw a5, 4(sp)
  lw t0, 4(sp)
  mv a5, t0
  li t1, 100
  blt a5, t1, if.then15
  j if.else

if.then15:
  mv a5, a6
  mv s0, a7
  mv a7, s2
  mul s2, s0, a7
  mv s0, s3
  rem a7, s2, s0
  add s0, a5, a7
  mv a6, s0
  j if.end34

if.else:
  mv s0, s4
  mv a5, s5
  mv a6, s6
  mul s5, a5, a6
  mv a6, s7
  div a5, s5, a6
  sub a6, s0, a5
  mv s4, a6
  mv a5, s4
  li t1, 0
  blt a5, t1, if.then32
  j if.else33

if.then32:
  j while.end

if.else33:
  j if.end

if.end:
  j if.end34

if.end34:
  j if.end48

if.else35:
  mv s4, s8
  mv a5, s9
  mv s9, s10
  sub s10, a5, s9
  mv a5, s11
  mul s9, s10, a5
  add a5, s4, s9
  mv s8, a5
  mv s9, s8
  li t1, 200
  bgt s9, t1, if.then45
  j if.else46

if.then45:
  j while.cond

if.else46:
  j if.end47

if.end47:
  j if.end48

if.end48:
  mv s8, t4
  mv s9, t5
  mul t4, s8, s9
  mv s9, t6
  rem s8, t4, s9
  lw t0, 0(sp)
  mv s9, t0
  add t4, s8, s9
  sw t4, 12(sp)
  lw t0, 12(sp)
  mv t4, t0
  li t1, 2
  div s9, t4, t1
  lw t0, 8(sp)
  mv t4, t0
  li t1, 3
  rem s8, t4, t1
  mul t4, s9, s8
  sw t4, 0(sp)
  lw t0, 8(sp)
  mv t4, t0
  li t1, 1
  add s8, t4, t1
  sw s8, 8(sp)
  j while.cond

while.end:
  lw t0, 4(sp)
  mv t4, t0
  lw t0, 0(sp)
  mv s8, t0
  add s9, t4, s8
  mv a0, s9

  addi sp, sp, 0
  li a7, 93
  ecall
