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
  addi sp, sp, -112
mainEntry:
  li t0, 1
  mv t3, t0
  li t0, 2
  mv t4, t0
  li t0, 3
  mv s0, t0
  li t0, 4
  mv s1, t0
  li t0, 5
  mv s2, t0
  li t0, 6
  mv s3, t0
  li t0, 7
  mv s4, t0
  li t0, 8
  mv s5, t0
  li t0, 9
  mv s6, t0
  li t0, 10
  mv s7, t0
  li t0, 11
  mv s8, t0
  li t0, 12
  mv s9, t0
  li t0, 13
  mv s10, t0
  li t0, 14
  mv s11, t0
  li t0, 15
  mv a0, t0
  li t0, 16
  mv a1, t0
  li t0, 17
  mv a2, t0
  li t0, 18
  mv a3, t0
  li t0, 19
  mv a4, t0
  li t0, 20
  mv a5, t0
  li t0, 21
  mv a6, t0
  li t0, 22
  mv a7, t0
  li t0, 23
  mv t5, t0
  li t0, 24
  sw t0, 108(sp)
  li t0, 25
  sw t0, 104(sp)
  li t0, 26
  sw t0, 100(sp)
  li t0, 27
  sw t0, 0(sp)
  li t0, 28
  sw t0, 4(sp)
  li t0, 29
  sw t0, 8(sp)
  li t0, 30
  sw t0, 12(sp)
  li t0, 31
  sw t0, 16(sp)
  li t0, 32
  sw t0, 20(sp)
  li t0, 33
  sw t0, 24(sp)
  li t0, 34
  sw t0, 28(sp)
  li t0, 35
  sw t0, 32(sp)
  li t0, 36
  sw t0, 36(sp)
  li t0, 37
  sw t0, 40(sp)
  li t0, 38
  sw t0, 44(sp)
  li t0, 39
  sw t0, 48(sp)
  li t0, 40
  sw t0, 52(sp)
  li t0, 41
  sw t0, 56(sp)
  li t0, 42
  sw t0, 60(sp)
  li t0, 43
  sw t0, 64(sp)
  li t0, 44
  sw t0, 68(sp)
  li t0, 45
  sw t0, 72(sp)
  li t0, 46
  sw t0, 76(sp)
  li t0, 47
  sw t0, 80(sp)
  li t0, 48
  sw t0, 84(sp)
  li t0, 49
  sw t0, 88(sp)
  li t0, 50
  sw t0, 92(sp)
  li t0, 0
  sw t0, 96(sp)
  lw t0, 96(sp)
  mv gp, t0
  la t2, globalVar1
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar2
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar3
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar4
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar5
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  sw t6, 96(sp)
  lw t0, 96(sp)
  mv t6, t0
  la t2, globalVar6
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar7
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar8
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar9
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar10
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  sw gp, 96(sp)
  lw t0, 96(sp)
  mv gp, t0
  la t2, globalVar11
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar12
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar13
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar14
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar15
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  sw t6, 96(sp)
  lw t0, 96(sp)
  mv t6, t0
  la t2, globalVar16
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar17
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar18
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  la t2, globalVar19
  lw t0, 0(t2)
  mv ra, t0
  add t6, gp, ra
  la t2, globalVar20
  lw t0, 0(t2)
  mv ra, t0
  add gp, t6, ra
  sw gp, 96(sp)
  lw t0, 96(sp)
  mv gp, t0
  mv ra, t3
  add t3, gp, ra
  mv ra, t4
  add t4, t3, ra
  mv ra, s0
  add s0, t4, ra
  mv ra, s1
  add s1, s0, ra
  mv ra, s2
  add s2, s1, ra
  sw s2, 96(sp)
  lw t0, 96(sp)
  mv s2, t0
  mv ra, s3
  add s3, s2, ra
  mv ra, s4
  add s4, s3, ra
  mv ra, s5
  add s5, s4, ra
  mv ra, s6
  add s6, s5, ra
  mv ra, s7
  add s7, s6, ra
  sw s7, 96(sp)
  lw t0, 96(sp)
  mv s7, t0
  mv ra, s8
  add s8, s7, ra
  mv ra, s9
  add s9, s8, ra
  mv ra, s10
  add s10, s9, ra
  mv ra, s11
  add s11, s10, ra
  mv ra, a0
  add a0, s11, ra
  sw a0, 96(sp)
  lw t0, 96(sp)
  mv a0, t0
  mv ra, a1
  add a1, a0, ra
  mv ra, a2
  add a2, a1, ra
  mv ra, a3
  add a3, a2, ra
  mv ra, a4
  add a4, a3, ra
  mv ra, a5
  add a5, a4, ra
  sw a5, 96(sp)
  lw t0, 96(sp)
  mv a5, t0
  mv ra, a6
  add a6, a5, ra
  mv ra, a7
  add a7, a6, ra
  mv ra, t5
  add t5, a7, ra
  lw t0, 108(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 104(sp)
  mv ra, t0
  add t5, a7, ra
  sw t5, 96(sp)
  lw t0, 96(sp)
  mv t5, t0
  lw t0, 100(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 0(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 4(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 8(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 12(sp)
  mv ra, t0
  add a7, t5, ra
  sw a7, 96(sp)
  lw t0, 96(sp)
  mv a7, t0
  lw t0, 16(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 20(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 24(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 28(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 32(sp)
  mv ra, t0
  add t5, a7, ra
  sw t5, 96(sp)
  lw t0, 96(sp)
  mv t5, t0
  lw t0, 36(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 40(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 44(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 48(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 52(sp)
  mv ra, t0
  add a7, t5, ra
  sw a7, 96(sp)
  lw t0, 96(sp)
  mv a7, t0
  lw t0, 56(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 60(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 64(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 68(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 72(sp)
  mv ra, t0
  add t5, a7, ra
  sw t5, 96(sp)
  lw t0, 96(sp)
  mv t5, t0
  lw t0, 76(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 80(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 84(sp)
  mv ra, t0
  add a7, t5, ra
  lw t0, 88(sp)
  mv ra, t0
  add t5, a7, ra
  lw t0, 92(sp)
  mv ra, t0
  add a7, t5, ra
  sw a7, 96(sp)
  lw t0, 96(sp)
  mv a7, t0
  li t1, 2
  rem ra, a7, t1
  li t1, 0
  sub t0, ra, t1
  seqz a7, t0
  bnez a7, if.then
  j if.else

if.then:
  lw t0, 96(sp)
  mv a7, t0
  li t1, 1
  add ra, a7, t1
  mv a0, ra
 j done

if.else:
  lw t0, 96(sp)
  mv ra, t0
  li t1, 1
  sub a7, ra, t1
  mv a0, a7
 j done

if.end:
  li a0, 0
 j done

done:
  addi sp, sp, 112
  li a7, 93
  ecall
