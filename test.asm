  .text
  .globl main
main:
  addi sp, sp, -96
mainEntry:
  li t0, 0
  sw t0, 0(sp)
  li t0, 2
  mv s0, t0
  li t0, 50
  mv s1, t0
  li t0, 0
  sw t0, 12(sp)
  li t0, 0
  sw t0, 36(sp)
  li t0, 1
  sw t0, 32(sp)
  li t0, 1
  sw t0, 24(sp)
  li t0, 0
  sw t0, 8(sp)
  li t0, 1
  sw t0, 4(sp)
  li t0, 5
  sw t0, 20(sp)
  li t0, 1
  sw t0, 16(sp)
  j while.cond

while.cond:
  mv s11, s0
  mv a1, s1
  blt s11, a1, while.body
  j while.end30

while.body:
  li t0, 1
  mv a3, t0
  li t0, 2
  mv a4, t0
  j while.cond2

while.cond2:
  mv a5, a4
  mv a6, a4
  mul t3, a5, a6
  mv s8, s0
  ble t3, s8, while.body7
  j while.end

while.body7:
  mv s2, s0
  mv s10, a4
  rem s9, s2, s10
  li t1, 0
  beq s9, t1, if.then
  j if.else

if.then:
  li t0, 0
  mv a3, t0
  j while.end

if.else:
  j if.end

if.end:
  mv s5, a4
  li t1, 1
  add s4, s5, t1
  mv a4, s4
  j while.cond2

while.end:
  mv s3, a3
  li t1, 1
  beq s3, t1, if.then14
  j if.else25

if.then14:
  lw t0, 12(sp)
  sw t0, 44(sp)
  sw s0, 48(sp)
  lw t0, 44(sp)
  lw t1, 48(sp)
  add t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 12(sp)
  sw s0, 56(sp)
  lw t0, 56(sp)
  li t1, 10
  bgt t0, t1, if.then20
  j if.else23

if.then20:
  lw t0, 0(sp)
  sw t0, 64(sp)
  lw t0, 64(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 68(sp)
  lw t0, 68(sp)
  sw t0, 0(sp)
  j if.end24

if.else23:
  j if.end24

if.end24:
  j if.end27

if.else25:
  lw t0, 0(sp)
  sw t0, 72(sp)
  lw t0, 72(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 76(sp)
  lw t0, 76(sp)
  sw t0, 0(sp)
  j if.end27

if.end27:
  sw s0, 80(sp)
  lw t0, 80(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  mv s0, t0
  j while.cond

while.end30:
  j while.cond31

while.cond31:
  lw t0, 24(sp)
  mv s3, t0
  li t1, 15
  blt s3, t1, while.body34
  j while.end54

while.body34:
  lw t0, 36(sp)
  mv s5, t0
  li t1, 2
  rem s6, s5, t1
  li t1, 0
  beq s6, t1, if.then38
  j if.else42

if.then38:
  lw t0, 8(sp)
  mv s10, t0
  lw t0, 36(sp)
  mv s2, t0
  add s7, s10, s2
  sw s7, 8(sp)
  j if.end46

if.else42:
  lw t0, 8(sp)
  mv s8, t0
  lw t0, 36(sp)
  mv t3, t0
  li t1, 2
  div a6, t3, t1
  sub a5, s8, a6
  sw a5, 8(sp)
  j if.end46

if.end46:
  lw t0, 36(sp)
  mv a4, t0
  lw t0, 32(sp)
  mv a3, t0
  add a2, a4, a3
  sw a2, 28(sp)
  lw t0, 32(sp)
  mv a1, t0
  sw a1, 36(sp)
  lw t0, 28(sp)
  mv s11, t0
  sw s11, 32(sp)
  lw t0, 24(sp)
  mv s1, t0
  li t1, 1
  add s0, s1, t1
  sw s0, 24(sp)
  j while.cond31

while.end54:
  j while.cond55

while.cond55:
  lw t0, 16(sp)
  mv s0, t0
  lw t0, 20(sp)
  mv s1, t0
  ble s0, s1, while.body59
  j while.end73

while.body59:
  lw t0, 4(sp)
  mv a1, t0
  lw t0, 16(sp)
  mv a2, t0
  mul a3, a1, a2
  sw a3, 4(sp)
  lw t0, 16(sp)
  mv a4, t0
  li t1, 2
  rem a5, a4, t1
  li t1, 0
  beq a5, t1, if.then66
  j if.else69

if.then66:
  lw t0, 16(sp)
  mv t3, t0
  li t1, 2
  add s8, t3, t1
  sw s8, 16(sp)
  j if.end72

if.else69:
  lw t0, 16(sp)
  mv s7, t0
  li t1, 1
  add s2, s7, t1
  sw s2, 16(sp)
  j if.end72

if.end72:
  j while.cond55

while.end73:
  li t0, 0
  mv s2, t0
  lw t0, 12(sp)
  mv s7, t0
  lw t0, 8(sp)
  mv s8, t0
  bgt s7, s8, if.then77
  j if.else81

if.then77:
  lw t0, 4(sp)
  mv t3, t0
  lw t0, 0(sp)
  mv s8, t0
  sub s7, t3, s8
  mv s2, s7
  j if.end93

if.else81:
  lw t0, 12(sp)
  mv s7, t0
  lw t0, 8(sp)
  mv s8, t0
  blt s7, s8, if.then85
  j if.else89

if.then85:
  lw t0, 4(sp)
  mv t3, t0
  lw t0, 0(sp)
  mv s8, t0
  add s7, t3, s8
  mv s2, s7
  j if.end92

if.else89:
  lw t0, 0(sp)
  mv s7, t0
  li t1, 2
  mul s8, s7, t1
  mv s2, s8
  j if.end92

if.end92:
  j if.end93

if.end93:
  j while.cond94

while.cond94:
  mv s8, s2
  li t1, 0
  bgt s8, t1, while.body97
  j while.end116

while.body97:
  mv t3, s2
  li t1, 3
  rem a6, t3, t1
  li t1, 0
  beq a6, t1, if.then101
  j if.else104

if.then101:
  mv a4, s2
  li t1, 2
  div a3, a4, t1
  mv s2, a3
  j if.end115

if.else104:
  mv a2, s2
  li t1, 4
  rem a1, a2, t1
  li t1, 1
  beq a1, t1, if.then108
  j if.else111

if.then108:
  mv s1, s2
  li t1, 5
  sub s0, s1, t1
  mv s2, s0
  j if.end114

if.else111:
  mv s10, s2
  li t1, 1
  sub s9, s10, t1
  mv s2, s9
  j if.end114

if.end114:
  j if.end115

if.end115:
  j while.cond94

while.end116:
  mv s9, s2
  mv a0, s9

  addi sp, sp, 96
  li a7, 93
  ecall
