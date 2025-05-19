  .data
globalVar1:
  .word 1

  .data
globalVar2:
  .word 2

  .data
globalVar3:
  .word 3

  .data
globalVar4:
  .word 4

  .data
globalVar5:
  .word 5

  .data
globalVar6:
  .word 6

  .data
globalVar7:
  .word 7

  .data
globalVar8:
  .word 8

  .data
globalVar9:
  .word 9

  .data
globalVar10:
  .word 10

  .data
globalVar11:
  .word 11

  .data
globalVar12:
  .word 12

  .data
globalVar13:
  .word 13

  .data
globalVar14:
  .word 14

  .data
globalVar15:
  .word 15

  .data
globalVar16:
  .word 16

  .data
globalVar17:
  .word 17

  .data
globalVar18:
  .word 18

  .data
globalVar19:
  .word 19

  .data
globalVar20:
  .word 20

  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv t4, t0
  li t0, 3
  mv t4, t0
  li t0, 4
  mv t4, t0
  li t0, 5
  mv t4, t0
  li t0, 6
  mv t4, t0
  li t0, 7
  mv t4, t0
  li t0, 8
  mv t4, t0
  li t0, 9
  mv t4, t0
  li t0, 10
  mv t4, t0
  li t0, 11
  mv t4, t0
  li t0, 12
  mv t4, t0
  li t0, 13
  mv t4, t0
  li t0, 14
  mv t4, t0
  li t0, 15
  mv t4, t0
  li t0, 16
  mv t4, t0
  li t0, 17
  mv t4, t0
  li t0, 18
  mv t4, t0
  li t0, 19
  mv t4, t0
  li t0, 20
  mv t4, t0
  li t0, 21
  mv t4, t0
  li t0, 22
  mv t4, t0
  li t0, 23
  mv t4, t0
  li t0, 24
  mv t4, t0
  li t0, 25
  mv t4, t0
  li t0, 26
  mv t4, t0
  li t0, 27
  mv t4, t0
  li t0, 28
  mv t4, t0
  li t0, 29
  mv t4, t0
  li t0, 30
  mv t4, t0
  li t0, 31
  mv t4, t0
  li t0, 32
  mv t4, t0
  li t0, 33
  mv t4, t0
  li t0, 34
  mv t4, t0
  li t0, 35
  mv t4, t0
  li t0, 36
  mv t4, t0
  li t0, 37
  mv t4, t0
  li t0, 38
  mv t4, t0
  li t0, 39
  mv t4, t0
  li t0, 40
  mv t4, t0
  li t0, 41
  mv t4, t0
  li t0, 42
  mv t4, t0
  li t0, 43
  mv t4, t0
  li t0, 44
  mv t4, t0
  li t0, 45
  mv t4, t0
  li t0, 46
  mv t4, t0
  li t0, 47
  mv t4, t0
  li t0, 48
  mv t4, t0
  li t0, 49
  mv t4, t0
  li t0, 50
  mv t4, t0
  li t0, 0
  mv t4, t0
  li t0, 50
  mv s0, t0
  j while.cond

while.cond:
  mv s1, s0
  li t1, 0
  slt s2, s1, t1
  seqz s2, s2
  bnez s2, while.body
  j while.end

while.body:
  mv s3, t4
  mv s4, s0
  add s5, s3, s4
  la t2, globalVar1
  lw t0, 0(t2)
  mv s6, t0
  add s7, s5, s6
  mv s8, t3
  add s9, s7, s8
  mv t4, s9
  mv s10, s0
  li t1, 1
  sub s11, s10, t1
  mv s0, s11
  j while.cond

while.end:
  mv s11, t4
  mv a0, s11

done:
  addi sp, sp, 0
  li a7, 93
  ecall
