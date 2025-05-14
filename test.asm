  .data
x:
  .word 1

  .data
y:
  .word 2

  .data
z:
  .word 3

  .data
a:
  .word 4

  .data
b:
  .word 5

  .data
c:
  .word 6

  .data
d:
  .word 7

  .data
e:
  .word 8

  .data
f:
  .word 9

  .data
g:
  .word 10

  .data
h:
  .word 11

  .data
i:
  .word 12

  .data
j:
  .word 13

  .data
k:
  .word 14

  .data
l:
  .word 15

  .data
m:
  .word 16

  .data
n:
  .word 17

  .data
o:
  .word 18

  .data
p:
  .word 19

  .data
q:
  .word 20

  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 1
  mv s0, t0
  li t0, 2
  mv a1, t0
  li t0, 3
  mv a2, t0
  li t0, 4
  mv a3, t0
  li t0, 5
  mv a4, t0
  li t0, 6
  mv a5, t0
  li t0, 7
  mv a6, t0
  li t0, 8
  mv a7, t0
  li t0, 9
  mv s2, t0
  li t0, 10
  mv s3, t0
  li t0, 11
  mv s4, t0
  li t0, 12
  mv s5, t0
  li t0, 13
  mv s6, t0
  li t0, 14
  mv s7, t0
  li t0, 15
  mv s8, t0
  li t0, 16
  mv s9, t0
  li t0, 17
  mv s10, t0
  li t0, 18
  mv s11, t0
  li t0, 19
  mv t3, t0
  li t0, 20
  mv t4, t0
  la t2, x
  lw t5, 0(t2)
  li t1, 1
  add t6, t5, t1
  la t2, x
  sw t6, 0(t2)
  la t2, y
  lw t5, 0(t2)
  li t1, 2
  add t6, t5, t1
  la t2, y
  sw t6, 0(t2)
  la t2, z
  lw t5, 0(t2)
  li t1, 3
  add t6, t5, t1
  la t2, z
  sw t6, 0(t2)
  la t2, a
  lw t5, 0(t2)
  li t1, 4
  add t6, t5, t1
  la t2, a
  sw t6, 0(t2)
  la t2, b
  lw t5, 0(t2)
  li t1, 5
  add t6, t5, t1
  la t2, b
  sw t6, 0(t2)
  la t2, c
  lw t5, 0(t2)
  li t1, 6
  add t6, t5, t1
  la t2, c
  sw t6, 0(t2)
  la t2, d
  lw t5, 0(t2)
  li t1, 7
  add t6, t5, t1
  la t2, d
  sw t6, 0(t2)
  la t2, e
  lw t5, 0(t2)
  li t1, 8
  add t6, t5, t1
  la t2, e
  sw t6, 0(t2)
  la t2, f
  lw t5, 0(t2)
  li t1, 9
  add t6, t5, t1
  la t2, f
  sw t6, 0(t2)
  la t2, g
  lw t5, 0(t2)
  li t1, 10
  add t6, t5, t1
  la t2, g
  sw t6, 0(t2)
  la t2, h
  lw t5, 0(t2)
  li t1, 11
  add t6, t5, t1
  la t2, h
  sw t6, 0(t2)
  la t2, i
  lw t5, 0(t2)
  li t1, 12
  add t6, t5, t1
  la t2, i
  sw t6, 0(t2)
  la t2, j
  lw t5, 0(t2)
  li t1, 13
  add t6, t5, t1
  la t2, j
  sw t6, 0(t2)
  la t2, k
  lw t5, 0(t2)
  li t1, 14
  add t6, t5, t1
  la t2, k
  sw t6, 0(t2)
  la t2, l
  lw t5, 0(t2)
  li t1, 15
  add t6, t5, t1
  la t2, l
  sw t6, 0(t2)
  la t2, m
  lw t5, 0(t2)
  li t1, 16
  add t6, t5, t1
  la t2, m
  sw t6, 0(t2)
  la t2, n
  lw t5, 0(t2)
  li t1, 17
  add t6, t5, t1
  la t2, n
  sw t6, 0(t2)
  la t2, o
  lw t5, 0(t2)
  li t1, 18
  add t6, t5, t1
  la t2, o
  sw t6, 0(t2)
  la t2, p
  lw t5, 0(t2)
  li t1, 19
  add t6, t5, t1
  la t2, p
  sw t6, 0(t2)
  la t2, q
  lw t5, 0(t2)
  li t1, 20
  add t6, t5, t1
  la t2, q
  sw t6, 0(t2)
  mv t5, s0
  li t1, 2
  mul t6, t5, t1
  mv s0, t6
  mv t5, a1
  li t1, 2
  mul t6, t5, t1
  mv a1, t6
  mv t5, a2
  li t1, 2
  mul t6, t5, t1
  mv a2, t6
  mv t5, a3
  li t1, 2
  mul t6, t5, t1
  mv a3, t6
  mv t5, a4
  li t1, 2
  mul t6, t5, t1
  mv a4, t6
  mv t5, a5
  li t1, 2
  mul t6, t5, t1
  mv a5, t6
  mv t5, a6
  li t1, 2
  mul t6, t5, t1
  mv a6, t6
  mv t5, a7
  li t1, 2
  mul t6, t5, t1
  mv a7, t6
  mv t5, s2
  li t1, 2
  mul t6, t5, t1
  mv s2, t6
  mv t5, s3
  li t1, 2
  mul t6, t5, t1
  mv s3, t6
  mv t5, s4
  li t1, 2
  mul t6, t5, t1
  mv s4, t6
  mv t5, s5
  li t1, 2
  mul t6, t5, t1
  mv s5, t6
  mv t5, s6
  li t1, 2
  mul t6, t5, t1
  mv s6, t6
  mv t5, s7
  li t1, 2
  mul t6, t5, t1
  mv s7, t6
  mv t5, s8
  li t1, 2
  mul t6, t5, t1
  mv s8, t6
  mv t5, s9
  li t1, 2
  mul t6, t5, t1
  mv s9, t6
  mv t5, s10
  li t1, 2
  mul t6, t5, t1
  mv s10, t6
  mv t5, s11
  li t1, 2
  mul t6, t5, t1
  mv s11, t6
  mv t5, t3
  li t1, 2
  mul t6, t5, t1
  mv t3, t6
  mv t5, t4
  li t1, 2
  mul t6, t5, t1
  mv t4, t6
  mv t5, s0
  mv t6, a1
  add s0, t5, t6
  mv t6, a2
  add t5, s0, t6
  mv t6, a3
  add s0, t5, t6
  mv t6, a4
  add t5, s0, t6
  mv t6, a5
  add s0, t5, t6
  mv t6, a6
  add t5, s0, t6
  mv t6, a7
  add s0, t5, t6
  mv t6, s2
  add t5, s0, t6
  mv t6, s3
  add s0, t5, t6
  mv t6, s4
  add t5, s0, t6
  mv t6, s5
  add s0, t5, t6
  mv t6, s6
  add t5, s0, t6
  mv t6, s7
  add s0, t5, t6
  mv t6, s8
  add t5, s0, t6
  mv t6, s9
  add s0, t5, t6
  mv t6, s10
  add t5, s0, t6
  mv t6, s11
  add s0, t5, t6
  mv t6, t3
  add t5, s0, t6
  mv t6, t4
  add s0, t5, t6
  la t2, x
  lw t6, 0(t2)
  add t5, s0, t6
  la t2, y
  lw s0, 0(t2)
  add t6, t5, s0
  la t2, z
  lw t5, 0(t2)
  add s0, t6, t5
  la t2, a
  lw t6, 0(t2)
  add t5, s0, t6
  la t2, b
  lw s0, 0(t2)
  add t6, t5, s0
  la t2, c
  lw t5, 0(t2)
  add s0, t6, t5
  la t2, d
  lw t6, 0(t2)
  add t5, s0, t6
  la t2, e
  lw s0, 0(t2)
  add t6, t5, s0
  la t2, f
  lw t5, 0(t2)
  add s0, t6, t5
  la t2, g
  lw t6, 0(t2)
  add t5, s0, t6
  la t2, h
  lw s0, 0(t2)
  add t6, t5, s0
  la t2, i
  lw t5, 0(t2)
  add s0, t6, t5
  la t2, j
  lw t6, 0(t2)
  add t5, s0, t6
  la t2, k
  lw s0, 0(t2)
  add t6, t5, s0
  la t2, l
  lw t5, 0(t2)
  add s0, t6, t5
  la t2, m
  lw t6, 0(t2)
  add t5, s0, t6
  la t2, n
  lw s0, 0(t2)
  add t6, t5, s0
  la t2, o
  lw t5, 0(t2)
  add s0, t6, t5
  la t2, p
  lw t6, 0(t2)
  add t5, s0, t6
  la t2, q
  lw s0, 0(t2)
  add t6, t5, s0
  mv a0, t6
  addi sp, sp, 0
  li a7, 93
  ecall
