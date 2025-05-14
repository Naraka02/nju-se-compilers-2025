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
  li t0, 10
  mv a5, t0
  li t0, 11
  mv a6, t0
  li t0, 12
  mv a7, t0
  li t0, 13
  mv s2, t0
  li t0, 14
  mv s3, t0
  li t0, 15
  mv s4, t0
  li t0, 16
  mv s5, t0
  li t0, 17
  mv s6, t0
  li t0, 18
  mv s7, t0
  li t0, 19
  mv s8, t0
  li t0, 20
  mv s9, t0
  li t0, 21
  mv s10, t0
  li t0, 22
  mv s11, t0
  li t0, 23
  mv t3, t0
  li t0, 24
  mv t4, t0
  li t0, 25
  mv t5, t0
  li t0, 26
  sw t0, 0(sp)
  li t0, 0
  sw t0, 8(sp)
  j while.cond

while.cond:
  lw t0, 8(sp)
  mv t6, t0
  li t1, 8
  blt t6, t1, while.body
  j while.end

while.body:
  sw s0, 16(sp)
  mv s0, s1
  lw t0, 16(sp)
  mul t6, t0, s0
  mv s1, a1
  mv s0, a2
  rem a1, s1, s0
  add s0, t6, a1
  mv a1, a3
  mv t6, a4
  div a3, a1, t6
  sub t6, s0, a3
  sw t6, 4(sp)
  lw t0, 4(sp)
  mv a3, t0
  li t1, 50
  bgt a3, t1, if.then
  j if.else34

if.then:
  lw t0, 4(sp)
  mv s0, t0
  li t1, 15
  mul a3, s0, t1
  li t1, 9
  div s0, a3, t1
  sw s0, 4(sp)
  lw t0, 4(sp)
  mv a3, t0
  li t1, 100
  blt a3, t1, if.then14
  j if.else

if.then14:
  mv a3, a5
  mv s0, a6
  mv a6, a7
  mul a7, s0, a6
  mv s0, s2
  rem a6, a7, s0
  add s0, a3, a6
  mv a5, s0
  j if.end33

if.else:
  mv s0, s3
  mv a3, s4
  mv a5, s5
  mul s4, a3, a5
  mv a5, s6
  div a3, s4, a5
  sub a5, s0, a3
  mv s3, a5
  mv a3, s3
  li t1, 0
  blt a3, t1, if.then31
  j if.else32

if.then31:
  j while.end

if.else32:
  j if.end

if.end:
  j if.end33

if.end33:
  j if.end47

if.else34:
  mv s3, s7
  mv a3, s8
  mv s8, s9
  sub s9, a3, s8
  mv a3, s10
  mul s8, s9, a3
  add a3, s3, s8
  mv s7, a3
  mv s8, s7
  li t1, 200
  bgt s8, t1, if.then44
  j if.else45

if.then44:
  j while.cond

if.else45:
  j if.end46

if.end46:
  j if.end47

if.end47:
  mv s7, t3
  mv s8, t4
  mul t3, s7, s8
  mv s8, t5
  rem s7, t3, s8
  lw t0, 0(sp)
  mv s8, t0
  add t3, s7, s8
  mv s11, t3
  mv t3, s11
  li t1, 2
  div s8, t3, t1
  lw t0, 8(sp)
  mv s11, t0
  li t1, 3
  rem t3, s11, t1
  mul s11, s8, t3
  sw s11, 0(sp)
  lw t0, 8(sp)
  mv s11, t0
  li t1, 1
  add t3, s11, t1
  sw t3, 8(sp)
  j while.cond

while.end:
  lw t0, 4(sp)
  mv s11, t0
  lw t0, 0(sp)
  mv t3, t0
  add s8, s11, t3
  mv a0, s8

  addi sp, sp, 0
  li a7, 93
  ecall
