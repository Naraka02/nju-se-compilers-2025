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
  addi sp, sp, -80
mainEntry:
  la t2, 76(sp)
  li t0, 1
  sw t0, 0(t2)
  la t2, 72(sp)
  li t0, 2
  sw t0, 0(t2)
  la t2, 68(sp)
  li t0, 3
  sw t0, 0(t2)
  la t2, 64(sp)
  li t0, 4
  sw t0, 0(t2)
  la t2, 60(sp)
  li t0, 5
  sw t0, 0(t2)
  la t2, 56(sp)
  li t0, 6
  sw t0, 0(t2)
  la t2, 52(sp)
  li t0, 7
  sw t0, 0(t2)
  la t2, 48(sp)
  li t0, 8
  sw t0, 0(t2)
  la t2, 44(sp)
  li t0, 9
  sw t0, 0(t2)
  la t2, 40(sp)
  li t0, 10
  sw t0, 0(t2)
  la t2, 36(sp)
  li t0, 11
  sw t0, 0(t2)
  la t2, 32(sp)
  li t0, 12
  sw t0, 0(t2)
  la t2, 28(sp)
  li t0, 13
  sw t0, 0(t2)
  la t2, 24(sp)
  li t0, 14
  sw t0, 0(t2)
  la t2, 20(sp)
  li t0, 15
  sw t0, 0(t2)
  la t2, 16(sp)
  li t0, 16
  sw t0, 0(t2)
  la t2, 12(sp)
  li t0, 17
  sw t0, 0(t2)
  la t2, 8(sp)
  li t0, 18
  sw t0, 0(t2)
  la t2, 4(sp)
  li t0, 19
  sw t0, 0(t2)
  la t2, 0(sp)
  li t0, 20
  sw t0, 0(t2)
  la t2, x
  lw t4, 0(t2)
  li t1, 1
  add t5, t4, t1
  la t2, x
  sw t5, 0(t2)
  la t2, y
  lw t6, 0(t2)
  li t1, 2
  add t3, t6, t1
  la t2, y
  sw t3, 0(t2)
  la t2, z
  lw t3, 0(t2)
  li t1, 3
  add s11, t3, t1
  la t2, z
  sw s11, 0(t2)
  la t2, a
  lw s11, 0(t2)
  li t1, 4
  add s10, s11, t1
  la t2, a
  sw s10, 0(t2)
  la t2, b
  lw s10, 0(t2)
  li t1, 5
  add s9, s10, t1
  la t2, b
  sw s9, 0(t2)
  la t2, c
  lw s9, 0(t2)
  li t1, 6
  add s8, s9, t1
  la t2, c
  sw s8, 0(t2)
  la t2, d
  lw s8, 0(t2)
  li t1, 7
  add s7, s8, t1
  la t2, d
  sw s7, 0(t2)
  la t2, e
  lw s7, 0(t2)
  li t1, 8
  add s6, s7, t1
  la t2, e
  sw s6, 0(t2)
  la t2, f
  lw s6, 0(t2)
  li t1, 9
  add s5, s6, t1
  la t2, f
  sw s5, 0(t2)
  la t2, g
  lw s5, 0(t2)
  li t1, 10
  add s4, s5, t1
  la t2, g
  sw s4, 0(t2)
  la t2, h
  lw s4, 0(t2)
  li t1, 11
  add s3, s4, t1
  la t2, h
  sw s3, 0(t2)
  la t2, i
  lw s3, 0(t2)
  li t1, 12
  add s2, s3, t1
  la t2, i
  sw s2, 0(t2)
  la t2, j
  lw s2, 0(t2)
  li t1, 13
  add a7, s2, t1
  la t2, j
  sw a7, 0(t2)
  la t2, k
  lw a7, 0(t2)
  li t1, 14
  add a6, a7, t1
  la t2, k
  sw a6, 0(t2)
  la t2, l
  lw a6, 0(t2)
  li t1, 15
  add a5, a6, t1
  la t2, l
  sw a5, 0(t2)
  la t2, m
  lw a5, 0(t2)
  li t1, 16
  add a4, a5, t1
  la t2, m
  sw a4, 0(t2)
  la t2, n
  lw a4, 0(t2)
  li t1, 17
  add a3, a4, t1
  la t2, n
  sw a3, 0(t2)
  la t2, o
  lw a3, 0(t2)
  li t1, 18
  add a2, a3, t1
  la t2, o
  sw a2, 0(t2)
  la t2, p
  lw a2, 0(t2)
  li t1, 19
  add a1, a2, t1
  la t2, p
  sw a1, 0(t2)
  la t2, q
  lw a1, 0(t2)
  li t1, 20
  add s1, a1, t1
  la t2, q
  sw s1, 0(t2)
  la t2, 76(sp)
  lw s1, 0(t2)
  mul s0, s1, 2
  la t2, 76(sp)
  sw s0, 0(t2)
  la t2, 72(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 72(sp)
  sw t4, 0(t2)
  la t2, 68(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 68(sp)
  sw t4, 0(t2)
  la t2, 64(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 64(sp)
  sw t4, 0(t2)
  la t2, 60(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 60(sp)
  sw t4, 0(t2)
  la t2, 56(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 56(sp)
  sw t4, 0(t2)
  la t2, 52(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 52(sp)
  sw t4, 0(t2)
  la t2, 48(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 48(sp)
  sw t4, 0(t2)
  la t2, 44(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 44(sp)
  sw t4, 0(t2)
  la t2, 40(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 40(sp)
  sw t4, 0(t2)
  la t2, 36(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 36(sp)
  sw t4, 0(t2)
  la t2, 32(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 32(sp)
  sw t4, 0(t2)
  la t2, 28(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 28(sp)
  sw t4, 0(t2)
  la t2, 24(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 24(sp)
  sw t4, 0(t2)
  la t2, 20(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 20(sp)
  sw t4, 0(t2)
  la t2, 16(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 16(sp)
  sw t4, 0(t2)
  la t2, 12(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 12(sp)
  sw t4, 0(t2)
  la t2, 8(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 8(sp)
  sw t4, 0(t2)
  la t2, 4(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 4(sp)
  sw t4, 0(t2)
  la t2, 0(sp)
  lw t4, 0(t2)
  mul t4, t4, 2
  la t2, 0(sp)
  sw t4, 0(t2)
  la t2, 76(sp)
  lw t4, 0(t2)
  la t2, 72(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 68(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 64(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 60(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 56(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 52(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 48(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 44(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 40(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 36(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 32(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 28(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 24(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 20(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 16(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 12(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 8(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 4(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, 0(sp)
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, x
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, y
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, z
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, a
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, b
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, c
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, d
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, e
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, f
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, g
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, h
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, i
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, j
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, k
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, l
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, m
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, n
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, o
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, p
  lw t5, 0(t2)
  add t4, t4, t5
  la t2, q
  lw t5, 0(t2)
  add t4, t4, t5
  mv a0, t4
  addi sp, sp, 0
  li a7, 93
  ecall
