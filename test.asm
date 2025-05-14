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
  mv a6, t0
  li t0, 9
  mv a7, t0
  li t0, 10
  mv s2, t0
  li t0, 11
  mv s3, t0
  li t0, 12
  mv s4, t0
  li t0, 13
  mv s5, t0
  li t0, 14
  mv s6, t0
  li t0, 15
  mv s7, t0
  li t0, 16
  mv s8, t0
  li t0, 17
  mv s9, t0
  li t0, 18
  mv s10, t0
  li t0, 19
  mv s11, t0
  li t0, 20
  mv t3, t0
  la t2, x
  lw t4, 0(t2)
  li t1, 1
  add t4, t4, t1
  la t2, x
  sw t4, 0(t2)
  la t2, y
  lw t4, 0(t2)
  li t1, 2
  add t4, t4, t1
  la t2, y
  sw t4, 0(t2)
  la t2, z
  lw t4, 0(t2)
  li t1, 3
  add t4, t4, t1
  la t2, z
  sw t4, 0(t2)
  la t2, a
  lw t4, 0(t2)
  li t1, 4
  add t4, t4, t1
  la t2, a
  sw t4, 0(t2)
  la t2, b
  lw t4, 0(t2)
  li t1, 5
  add t4, t4, t1
  la t2, b
  sw t4, 0(t2)
  la t2, c
  lw t4, 0(t2)
  li t1, 6
  add t4, t4, t1
  la t2, c
  sw t4, 0(t2)
  la t2, d
  lw t4, 0(t2)
  li t1, 7
  add t4, t4, t1
  la t2, d
  sw t4, 0(t2)
  la t2, e
  lw t4, 0(t2)
  li t1, 8
  add t4, t4, t1
  la t2, e
  sw t4, 0(t2)
  la t2, f
  lw t4, 0(t2)
  li t1, 9
  add t4, t4, t1
  la t2, f
  sw t4, 0(t2)
  la t2, g
  lw t4, 0(t2)
  li t1, 10
  add t4, t4, t1
  la t2, g
  sw t4, 0(t2)
  la t2, h
  lw t4, 0(t2)
  li t1, 11
  add t4, t4, t1
  la t2, h
  sw t4, 0(t2)
  la t2, i
  lw t4, 0(t2)
  li t1, 12
  add t4, t4, t1
  la t2, i
  sw t4, 0(t2)
  la t2, j
  lw t4, 0(t2)
  li t1, 13
  add t4, t4, t1
  la t2, j
  sw t4, 0(t2)
  la t2, k
  lw t4, 0(t2)
  li t1, 14
  add t4, t4, t1
  la t2, k
  sw t4, 0(t2)
  la t2, l
  lw t4, 0(t2)
  li t1, 15
  add t4, t4, t1
  la t2, l
  sw t4, 0(t2)
  la t2, m
  lw t4, 0(t2)
  li t1, 16
  add t4, t4, t1
  la t2, m
  sw t4, 0(t2)
  la t2, n
  lw t4, 0(t2)
  li t1, 17
  add t4, t4, t1
  la t2, n
  sw t4, 0(t2)
  la t2, o
  lw t4, 0(t2)
  li t1, 18
  add t4, t4, t1
  la t2, o
  sw t4, 0(t2)
  la t2, p
  lw t4, 0(t2)
  li t1, 19
  add t4, t4, t1
  la t2, p
  sw t4, 0(t2)
  la t2, q
  lw t4, 0(t2)
  li t1, 20
  add t4, t4, t1
  la t2, q
  sw t4, 0(t2)
  mv t4, s0
  li t1, 2
  mul t4, t4, t1
  mv t4, s0
  mv t4, s1
  li t1, 2
  mul t4, t4, t1
  mv t4, s1
  mv t4, a1
  li t1, 2
  mul t4, t4, t1
  mv t4, a1
  mv t4, a2
  li t1, 2
  mul t4, t4, t1
  mv t4, a2
  mv t4, a3
  li t1, 2
  mul t4, t4, t1
  mv t4, a3
  mv t4, a4
  li t1, 2
  mul t4, t4, t1
  mv t4, a4
  mv t4, a5
  li t1, 2
  mul t4, t4, t1
  mv t4, a5
  mv t4, a6
  li t1, 2
  mul t4, t4, t1
  mv t4, a6
  mv t4, a7
  li t1, 2
  mul t4, t4, t1
  mv t4, a7
  mv t4, s2
  li t1, 2
  mul t4, t4, t1
  mv t4, s2
  mv t4, s3
  li t1, 2
  mul t4, t4, t1
  mv t4, s3
  mv t4, s4
  li t1, 2
  mul t4, t4, t1
  mv t4, s4
  mv t4, s5
  li t1, 2
  mul t4, t4, t1
  mv t4, s5
  mv t4, s6
  li t1, 2
  mul t4, t4, t1
  mv t4, s6
  mv t4, s7
  li t1, 2
  mul t4, t4, t1
  mv t4, s7
  mv t4, s8
  li t1, 2
  mul t4, t4, t1
  mv t4, s8
  mv t4, s9
  li t1, 2
  mul t4, t4, t1
  mv t4, s9
  mv t4, s10
  li t1, 2
  mul t4, t4, t1
  mv t4, s10
  mv t4, s11
  li t1, 2
  mul t4, t4, t1
  mv t4, s11
  mv t4, t3
  li t1, 2
  mul t4, t4, t1
  mv t4, t3
  mv s1, s0
  mv s0, s1
  add a1, s1, s0
  mv s0, a1
  add a2, a1, s0
  mv s0, a2
  add a3, a2, s0
  mv s0, a3
  add a4, a3, s0
  mv s0, a4
  add a5, a4, s0
  mv s0, a5
  add a6, a5, s0
  mv s0, a6
  add a7, a6, s0
  mv s0, a7
  add s2, a7, s0
  mv s0, s2
  add s3, s2, s0
  mv s0, s3
  add s4, s3, s0
  mv s0, s4
  add s5, s4, s0
  mv s0, s5
  add s6, s5, s0
  mv s0, s6
  add s7, s6, s0
  mv s0, s7
  add s8, s7, s0
  mv s0, s8
  add s9, s8, s0
  mv s0, s9
  add s10, s9, s0
  mv s0, s10
  add s11, s10, s0
  mv s0, s11
  add t3, s11, s0
  mv s0, t3
  add t3, t3, s0
  la t2, x
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, y
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, z
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, a
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, b
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, c
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, d
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, e
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, f
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, g
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, h
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, i
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, j
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, k
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, l
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, m
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, n
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, o
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, p
  lw s0, 0(t2)
  add t3, t3, s0
  la t2, q
  lw s0, 0(t2)
  add t3, t3, s0
  mv a0, t3
  addi sp, sp, 0
  li a7, 93
  ecall
