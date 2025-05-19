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
  li t3, 1
  li t4, 2
  li s0, 3
  li s1, 4
  li s2, 5
  li s3, 6
  li s4, 7
  li s5, 8
  li s6, 9
  li s7, 10
  li s8, 11
  li s9, 12
  li s10, 13
  li s11, 14
  li a0, 15
  li a1, 16
  li a2, 17
  li a3, 18
  li a4, 19
  li a5, 20
  li a6, 21
  li a7, 22
  li t5, 23
  li t6, 24
  li t0, 25
  sw t0, 104(sp)
  li t0, 26
  sw t0, 100(sp)
  li t0, 27
  sw t0, 96(sp)
  li t0, 28
  sw t0, 0(sp)
  li t0, 29
  sw t0, 4(sp)
  li t0, 30
  sw t0, 8(sp)
  li t0, 31
  sw t0, 12(sp)
  li t0, 32
  sw t0, 16(sp)
  li t0, 33
  sw t0, 20(sp)
  li t0, 34
  sw t0, 24(sp)
  li t0, 35
  sw t0, 28(sp)
  li t0, 36
  sw t0, 32(sp)
  li t0, 37
  sw t0, 36(sp)
  li t0, 38
  sw t0, 40(sp)
  li t0, 39
  sw t0, 44(sp)
  li t0, 40
  sw t0, 48(sp)
  li t0, 41
  sw t0, 52(sp)
  li t0, 42
  sw t0, 56(sp)
  li t0, 43
  sw t0, 60(sp)
  li t0, 44
  sw t0, 64(sp)
  li t0, 45
  sw t0, 68(sp)
  li t0, 46
  sw t0, 72(sp)
  li t0, 47
  sw t0, 76(sp)
  li t0, 48
  sw t0, 80(sp)
  li t0, 49
  sw t0, 84(sp)
  li t0, 50
  sw t0, 88(sp)
  li t0, 0
  sw t0, 92(sp)
  lw tp, 92(sp)
  la t2, globalVar1
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar2
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar3
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar4
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar5
  lw gp, 0(t2)
  add ra, tp, gp
  sw ra, 92(sp)
  lw ra, 92(sp)
  la t2, globalVar6
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar7
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar8
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar9
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar10
  lw gp, 0(t2)
  add tp, ra, gp
  sw tp, 92(sp)
  lw tp, 92(sp)
  la t2, globalVar11
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar12
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar13
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar14
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar15
  lw gp, 0(t2)
  add ra, tp, gp
  sw ra, 92(sp)
  lw ra, 92(sp)
  la t2, globalVar16
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar17
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar18
  lw gp, 0(t2)
  add tp, ra, gp
  la t2, globalVar19
  lw gp, 0(t2)
  add ra, tp, gp
  la t2, globalVar20
  lw gp, 0(t2)
  add tp, ra, gp
  sw tp, 92(sp)
  lw tp, 92(sp)
  mv gp, t3
  add t3, tp, gp
  mv gp, t4
  add t4, t3, gp
  mv gp, s0
  add s0, t4, gp
  mv gp, s1
  add s1, s0, gp
  mv gp, s2
  add s2, s1, gp
  sw s2, 92(sp)
  lw s2, 92(sp)
  mv gp, s3
  add s3, s2, gp
  mv gp, s4
  add s4, s3, gp
  mv gp, s5
  add s5, s4, gp
  mv gp, s6
  add s6, s5, gp
  mv gp, s7
  add s7, s6, gp
  sw s7, 92(sp)
  lw s7, 92(sp)
  mv gp, s8
  add s8, s7, gp
  mv gp, s9
  add s9, s8, gp
  mv gp, s10
  add s10, s9, gp
  mv gp, s11
  add s11, s10, gp
  mv gp, a0
  add a0, s11, gp
  sw a0, 92(sp)
  lw a0, 92(sp)
  mv gp, a1
  add a1, a0, gp
  mv gp, a2
  add a2, a1, gp
  mv gp, a3
  add a3, a2, gp
  mv gp, a4
  add a4, a3, gp
  mv gp, a5
  add a5, a4, gp
  sw a5, 92(sp)
  lw a5, 92(sp)
  mv gp, a6
  add a6, a5, gp
  mv gp, a7
  add a7, a6, gp
  mv gp, t5
  add t5, a7, gp
  mv gp, t6
  add t6, t5, gp
  lw gp, 104(sp)
  add t5, t6, gp
  sw t5, 92(sp)
  lw t5, 92(sp)
  lw gp, 100(sp)
  add t6, t5, gp
  lw gp, 96(sp)
  add t5, t6, gp
  lw gp, 0(sp)
  add t6, t5, gp
  lw gp, 4(sp)
  add t5, t6, gp
  lw gp, 8(sp)
  add t6, t5, gp
  sw t6, 92(sp)
  lw t6, 92(sp)
  lw gp, 12(sp)
  add t5, t6, gp
  lw gp, 16(sp)
  add t6, t5, gp
  lw gp, 20(sp)
  add t5, t6, gp
  lw gp, 24(sp)
  add t6, t5, gp
  lw gp, 28(sp)
  add t5, t6, gp
  sw t5, 92(sp)
  lw t5, 92(sp)
  lw gp, 32(sp)
  add t6, t5, gp
  lw gp, 36(sp)
  add t5, t6, gp
  lw gp, 40(sp)
  add t6, t5, gp
  lw gp, 44(sp)
  add t5, t6, gp
  lw gp, 48(sp)
  add t6, t5, gp
  sw t6, 92(sp)
  lw t6, 92(sp)
  lw gp, 52(sp)
  add t5, t6, gp
  lw gp, 56(sp)
  add t6, t5, gp
  lw gp, 60(sp)
  add t5, t6, gp
  lw gp, 64(sp)
  add t6, t5, gp
  lw gp, 68(sp)
  add t5, t6, gp
  sw t5, 92(sp)
  lw t5, 92(sp)
  lw gp, 72(sp)
  add t6, t5, gp
  lw gp, 76(sp)
  add t5, t6, gp
  lw gp, 80(sp)
  add t6, t5, gp
  lw gp, 84(sp)
  add t5, t6, gp
  lw gp, 88(sp)
  add t6, t5, gp
  sw t6, 92(sp)
  lw t6, 92(sp)
  li t1, 2
  rem gp, t6, t1
  li t1, 0
  sub t0, gp, t1
  seqz t6, t0
  bnez t6, if.then
  j if.else

if.then:
  lw t6, 92(sp)
  li t1, 1
  add gp, t6, t1
  mv a0, gp
  j done

if.else:
  lw gp, 92(sp)
  li t1, 1
  sub t6, gp, t1
  mv a0, t6
  j done

if.end:
  li a0, 0
  j done

done:
  addi sp, sp, 112
  li a7, 93
  ecall
