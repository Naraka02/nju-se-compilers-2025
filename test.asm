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
  sw t0, 0(s0)
  li t0, 2
  sw t0, 0(s1)
  li t0, 3
  sw t0, 0(s2)
  li t0, 4
  sw t0, 0(s3)
  li t0, 5
  sw t0, 0(s4)
  li t0, 6
  sw t0, 0(s5)
  li t0, 7
  sw t0, 0(s6)
  li t0, 8
  sw t0, 0(s7)
  li t0, 9
  sw t0, 0(s8)
  li t0, 10
  sw t0, 0(s9)
  li t0, 11
  sw t0, 0(s10)
  li t0, 12
  sw t0, 0(s11)
  li t0, 13
  sw t0, 0(a0)
  li t0, 14
  sw t0, 0(a1)
  li t0, 15
  sw t0, 0(a2)
  li t0, 16
  sw t0, 0(a3)
  li t0, 17
  sw t0, 0(a4)
  li t0, 18
  sw t0, 0(a5)
  li t0, 19
  sw t0, 0(a6)
  li t0, 20
  sw t0, 0(a7)
  la t1, x
  lw t0, 0(t1)
  mv t5, t0
  li t1, 1
  add t6, t5, t1
  la t1, x
  sw t6, 0(t1)
  la t1, y
  lw t0, 0(t1)
  mv t6, t0
  li t1, 2
  add t5, t6, t1
  la t1, y
  sw t5, 0(t1)
  la t1, z
  lw t0, 0(t1)
  mv t5, t0
  li t1, 3
  add t6, t5, t1
  la t1, z
  sw t6, 0(t1)
  la t1, a
  lw t0, 0(t1)
  mv t6, t0
  li t1, 4
  add t5, t6, t1
  la t1, a
  sw t5, 0(t1)
  la t1, b
  lw t0, 0(t1)
  mv t5, t0
  li t1, 5
  add t6, t5, t1
  la t1, b
  sw t6, 0(t1)
  la t1, c
  lw t0, 0(t1)
  mv t6, t0
  li t1, 6
  add t5, t6, t1
  la t1, c
  sw t5, 0(t1)
  la t1, d
  lw t0, 0(t1)
  mv t5, t0
  li t1, 7
  add t6, t5, t1
  la t1, d
  sw t6, 0(t1)
  la t1, e
  lw t0, 0(t1)
  mv t6, t0
  li t1, 8
  add t5, t6, t1
  la t1, e
  sw t5, 0(t1)
  la t1, f
  lw t0, 0(t1)
  mv t5, t0
  li t1, 9
  add t6, t5, t1
  la t1, f
  sw t6, 0(t1)
  la t1, g
  lw t0, 0(t1)
  mv t6, t0
  li t1, 10
  add t5, t6, t1
  la t1, g
  sw t5, 0(t1)
  la t1, h
  lw t0, 0(t1)
  mv t5, t0
  li t1, 11
  add t6, t5, t1
  la t1, h
  sw t6, 0(t1)
  la t1, i
  lw t0, 0(t1)
  mv t6, t0
  li t1, 12
  add t5, t6, t1
  la t1, i
  sw t5, 0(t1)
  la t1, j
  lw t0, 0(t1)
  mv t5, t0
  li t1, 13
  add t6, t5, t1
  la t1, j
  sw t6, 0(t1)
  la t1, k
  lw t0, 0(t1)
  mv t6, t0
  li t1, 14
  add t5, t6, t1
  la t1, k
  sw t5, 0(t1)
  la t1, l
  lw t0, 0(t1)
  mv t5, t0
  li t1, 15
  add t6, t5, t1
  la t1, l
  sw t6, 0(t1)
  la t1, m
  lw t0, 0(t1)
  mv t6, t0
  li t1, 16
  add t5, t6, t1
  la t1, m
  sw t5, 0(t1)
  la t1, n
  lw t0, 0(t1)
  mv t5, t0
  li t1, 17
  add t6, t5, t1
  la t1, n
  sw t6, 0(t1)
  la t1, o
  lw t0, 0(t1)
  mv t6, t0
  li t1, 18
  add t5, t6, t1
  la t1, o
  sw t5, 0(t1)
  la t1, p
  lw t0, 0(t1)
  mv t5, t0
  li t1, 19
  add t6, t5, t1
  la t1, p
  sw t6, 0(t1)
  la t1, q
  lw t0, 0(t1)
  mv t6, t0
  li t1, 20
  add t5, t6, t1
  la t1, q
  sw t5, 0(t1)
  lw t0, 0(s0)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(s0)
  lw t0, 0(s1)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(s1)
  lw t0, 0(s2)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(s2)
  lw t0, 0(s3)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(s3)
  lw t0, 0(s4)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(s4)
  lw t0, 0(s5)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(s5)
  lw t0, 0(s6)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(s6)
  lw t0, 0(s7)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(s7)
  lw t0, 0(s8)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(s8)
  lw t0, 0(s9)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(s9)
  lw t0, 0(s10)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(s10)
  lw t0, 0(s11)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(s11)
  lw t0, 0(a0)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(a0)
  lw t0, 0(a1)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(a1)
  lw t0, 0(a2)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(a2)
  lw t0, 0(a3)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(a3)
  lw t0, 0(a4)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(a4)
  lw t0, 0(a5)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(a5)
  lw t0, 0(a6)
  mv t5, t0
  li t1, 2
  mul t6, t5, t1
  sw t6, 0(a6)
  lw t0, 0(a7)
  mv t6, t0
  li t1, 2
  mul t5, t6, t1
  sw t5, 0(a7)
  lw t0, 0(s0)
  mv t5, t0
  lw t0, 0(s1)
  mv s0, t0
  add s1, t5, s0
  lw t0, 0(s2)
  mv s0, t0
  add s2, s1, s0
  lw t0, 0(s3)
  mv s0, t0
  add s3, s2, s0
  lw t0, 0(s4)
  mv s0, t0
  add s4, s3, s0
  lw t0, 0(s5)
  mv s0, t0
  add s5, s4, s0
  lw t0, 0(s6)
  mv s0, t0
  add s6, s5, s0
  lw t0, 0(s7)
  mv s0, t0
  add s7, s6, s0
  lw t0, 0(s8)
  mv s0, t0
  add s8, s7, s0
  lw t0, 0(s9)
  mv s0, t0
  add s9, s8, s0
  lw t0, 0(s10)
  mv s0, t0
  add s10, s9, s0
  lw t0, 0(s11)
  mv s0, t0
  add s11, s10, s0
  lw t0, 0(a0)
  mv s0, t0
  add a0, s11, s0
  lw t0, 0(a1)
  mv s0, t0
  add a1, a0, s0
  lw t0, 0(a2)
  mv s0, t0
  add a2, a1, s0
  lw t0, 0(a3)
  mv s0, t0
  add a3, a2, s0
  lw t0, 0(a4)
  mv s0, t0
  add a4, a3, s0
  lw t0, 0(a5)
  mv s0, t0
  add a5, a4, s0
  lw t0, 0(a6)
  mv s0, t0
  add a6, a5, s0
  lw t0, 0(a7)
  mv s0, t0
  add a7, a6, s0
  la t1, x
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, y
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, z
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, a
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, b
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, c
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, d
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, e
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, f
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, g
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, h
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, i
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, j
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, k
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, l
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, m
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, n
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, o
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  la t1, p
  lw t0, 0(t1)
  mv s0, t0
  add a6, a7, s0
  la t1, q
  lw t0, 0(t1)
  mv s0, t0
  add a7, a6, s0
  mv a0, a7

done:
  addi sp, sp, 0
  li a7, 93
  ecall
