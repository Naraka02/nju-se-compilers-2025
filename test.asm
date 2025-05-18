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
  mv t4, t0
  li t0, 2
  mv s0, t0
  li t0, 3
  mv s1, t0
  li t0, 4
  mv s2, t0
  li t0, 5
  mv s3, t0
  li t0, 6
  mv s4, t0
  li t0, 7
  mv s5, t0
  li t0, 8
  mv s6, t0
  li t0, 9
  mv s7, t0
  li t0, 10
  mv s8, t0
  li t0, 11
  mv s9, t0
  li t0, 12
  mv s10, t0
  li t0, 13
  mv s11, t0
  li t0, 14
  mv a0, t0
  li t0, 15
  mv a1, t0
  li t0, 16
  mv a2, t0
  li t0, 17
  mv a3, t0
  li t0, 18
  mv a4, t0
  li t0, 19
  mv a5, t0
  li t0, 20
  mv a6, t0
  la t2, x
  lw t0, 0(t2)
  mv a7, t0
  li t1, 1
  add t5, a7, t1
  la t2, x
  sw t5, 0(t2)
  la t2, y
  lw t0, 0(t2)
  mv t5, t0
  li t1, 2
  add a7, t5, t1
  la t2, y
  sw a7, 0(t2)
  la t2, z
  lw t0, 0(t2)
  mv a7, t0
  li t1, 3
  add t5, a7, t1
  la t2, z
  sw t5, 0(t2)
  la t2, a
  lw t0, 0(t2)
  mv t5, t0
  li t1, 4
  add a7, t5, t1
  la t2, a
  sw a7, 0(t2)
  la t2, b
  lw t0, 0(t2)
  mv a7, t0
  li t1, 5
  add t5, a7, t1
  la t2, b
  sw t5, 0(t2)
  la t2, c
  lw t0, 0(t2)
  mv t5, t0
  li t1, 6
  add a7, t5, t1
  la t2, c
  sw a7, 0(t2)
  la t2, d
  lw t0, 0(t2)
  mv a7, t0
  li t1, 7
  add t5, a7, t1
  la t2, d
  sw t5, 0(t2)
  la t2, e
  lw t0, 0(t2)
  mv t5, t0
  li t1, 8
  add a7, t5, t1
  la t2, e
  sw a7, 0(t2)
  la t2, f
  lw t0, 0(t2)
  mv a7, t0
  li t1, 9
  add t5, a7, t1
  la t2, f
  sw t5, 0(t2)
  la t2, g
  lw t0, 0(t2)
  mv t5, t0
  li t1, 10
  add a7, t5, t1
  la t2, g
  sw a7, 0(t2)
  la t2, h
  lw t0, 0(t2)
  mv a7, t0
  li t1, 11
  add t5, a7, t1
  la t2, h
  sw t5, 0(t2)
  la t2, i
  lw t0, 0(t2)
  mv t5, t0
  li t1, 12
  add a7, t5, t1
  la t2, i
  sw a7, 0(t2)
  la t2, j
  lw t0, 0(t2)
  mv a7, t0
  li t1, 13
  add t5, a7, t1
  la t2, j
  sw t5, 0(t2)
  la t2, k
  lw t0, 0(t2)
  mv t5, t0
  li t1, 14
  add a7, t5, t1
  la t2, k
  sw a7, 0(t2)
  la t2, l
  lw t0, 0(t2)
  mv a7, t0
  li t1, 15
  add t5, a7, t1
  la t2, l
  sw t5, 0(t2)
  la t2, m
  lw t0, 0(t2)
  mv t5, t0
  li t1, 16
  add a7, t5, t1
  la t2, m
  sw a7, 0(t2)
  la t2, n
  lw t0, 0(t2)
  mv a7, t0
  li t1, 17
  add t5, a7, t1
  la t2, n
  sw t5, 0(t2)
  la t2, o
  lw t0, 0(t2)
  mv t5, t0
  li t1, 18
  add a7, t5, t1
  la t2, o
  sw a7, 0(t2)
  la t2, p
  lw t0, 0(t2)
  mv a7, t0
  li t1, 19
  add t5, a7, t1
  la t2, p
  sw t5, 0(t2)
  la t2, q
  lw t0, 0(t2)
  mv t5, t0
  li t1, 20
  add a7, t5, t1
  la t2, q
  sw a7, 0(t2)
  mv a7, t4
  li t1, 2
  mul t5, a7, t1
  mv t4, t5
  mv t5, s0
  li t1, 2
  mul a7, t5, t1
  mv s0, a7
  mv a7, s1
  li t1, 2
  mul t5, a7, t1
  mv s1, t5
  mv t5, s2
  li t1, 2
  mul a7, t5, t1
  mv s2, a7
  mv a7, s3
  li t1, 2
  mul t5, a7, t1
  mv s3, t5
  mv t5, s4
  li t1, 2
  mul a7, t5, t1
  mv s4, a7
  mv a7, s5
  li t1, 2
  mul t5, a7, t1
  mv s5, t5
  mv t5, s6
  li t1, 2
  mul a7, t5, t1
  mv s6, a7
  mv a7, s7
  li t1, 2
  mul t5, a7, t1
  mv s7, t5
  mv t5, s8
  li t1, 2
  mul a7, t5, t1
  mv s8, a7
  mv a7, s9
  li t1, 2
  mul t5, a7, t1
  mv s9, t5
  mv t5, s10
  li t1, 2
  mul a7, t5, t1
  mv s10, a7
  mv a7, s11
  li t1, 2
  mul t5, a7, t1
  mv s11, t5
  mv t5, a0
  li t1, 2
  mul a7, t5, t1
  mv a0, a7
  mv a7, a1
  li t1, 2
  mul t5, a7, t1
  mv a1, t5
  mv t5, a2
  li t1, 2
  mul a7, t5, t1
  mv a2, a7
  mv a7, a3
  li t1, 2
  mul t5, a7, t1
  mv a3, t5
  mv t5, a4
  li t1, 2
  mul a7, t5, t1
  mv a4, a7
  mv a7, a5
  li t1, 2
  mul t5, a7, t1
  mv a5, t5
  mv t5, a6
  li t1, 2
  mul a7, t5, t1
  mv a6, a7
  mv a7, t4
  mv t4, s0
  add s0, a7, t4
  mv t4, s1
  add s1, s0, t4
  mv t4, s2
  add s2, s1, t4
  mv t4, s3
  add s3, s2, t4
  mv t4, s4
  add s4, s3, t4
  mv t4, s5
  add s5, s4, t4
  mv t4, s6
  add s6, s5, t4
  mv t4, s7
  add s7, s6, t4
  mv t4, s8
  add s8, s7, t4
  mv t4, s9
  add s9, s8, t4
  mv t4, s10
  add s10, s9, t4
  mv t4, s11
  add s11, s10, t4
  mv t4, a0
  add a0, s11, t4
  mv t4, a1
  add a1, a0, t4
  mv t4, a2
  add a2, a1, t4
  mv t4, a3
  add a3, a2, t4
  mv t4, a4
  add a4, a3, t4
  mv t4, a5
  add a5, a4, t4
  mv t4, a6
  add a6, a5, t4
  la t2, x
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, y
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, z
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, a
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, b
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, c
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, d
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, e
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, f
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, g
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, h
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, i
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, j
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, k
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, l
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, m
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, n
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, o
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  la t2, p
  lw t0, 0(t2)
  mv t4, t0
  add a5, a6, t4
  la t2, q
  lw t0, 0(t2)
  mv t4, t0
  add a6, a5, t4
  mv a0, a6

done:
  addi sp, sp, 0
  li a7, 93
  ecall
