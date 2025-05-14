  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 6
  mv t3, t0
  li t0, 0
  mv s1, t0
  li t0, 0
  mv s0, t0
  j while.cond

while.cond:
  la t2, tmp_
  sw s0, 0(t2)
  la t2, tmp_1
  sw t3, 0(t2)
  la t2, tmp_
  lw t0, 0(t2)
  la t2, tmp_1
  lw t1, 0(t2)
  blt t0, t1, while.body
  j while.end23

while.body:
  la t2, tmp_2
  sw s0, 0(t2)
  la t2, tmp_2
  lw t0, 0(t2)
  mv s2, t0
  j while.cond3

while.cond3:
  la t2, tmp_4
  sw s2, 0(t2)
  la t2, tmp_5
  sw t3, 0(t2)
  la t2, tmp_4
  lw t0, 0(t2)
  la t2, tmp_5
  lw t1, 0(t2)
  blt t0, t1, while.body7
  j while.end

while.body7:
  la t2, tmp_8
  sw s2, 0(t2)
  la t2, tmp_9
  sw t3, 0(t2)
  la t2, tmp_9
  lw t0, 0(t2)
  li t1, 1
  sub sub, t0, t1
  la t2, tmp_8
  lw t0, 0(t2)
  la t2, sub
  lw t1, 0(t2)
  beq t0, t1, if.then
  j if.else

if.then:
  j while.end

if.else:
  j if.end

if.end:
  la t2, tmp_11
  sw s2, 0(t2)
  la t2, tmp_11
  lw t0, 0(t2)
  li t1, 2
  rem rem, t0, t1
  la t2, rem
  lw t0, 0(t2)
  li t1, 0
  beq t0, t1, if.then13
  j if.else15

if.then13:
  la t2, tmp_14
  sw s2, 0(t2)
  la t2, tmp_14
  lw t0, 0(t2)
  li t1, 1
  add add, t0, t1
  la t2, add
  lw t0, 0(t2)
  mv s2, t0
  j while.cond3

if.else15:
  j if.end16

if.end16:
  la t2, tmp_17
  sw s1, 0(t2)
  la t2, tmp_17
  lw t0, 0(t2)
  li t1, 1
  add add18, t0, t1
  la t2, add18
  lw t0, 0(t2)
  mv s1, t0
  la t2, tmp_19
  sw s2, 0(t2)
  la t2, tmp_19
  lw t0, 0(t2)
  li t1, 1
  add add20, t0, t1
  la t2, add20
  lw t0, 0(t2)
  mv s2, t0
  j while.cond3

while.end:
  la t2, tmp_21
  sw s0, 0(t2)
  la t2, tmp_21
  lw t0, 0(t2)
  li t1, 1
  add add22, t0, t1
  la t2, add22
  lw t0, 0(t2)
  mv s0, t0
  j while.cond

while.end23:
  la t2, tmp_24
  sw s1, 0(t2)
  la a0, tmp_24
  lw a0, 0(a0)

  addi sp, sp, 0
  li a7, 93
  ecall
