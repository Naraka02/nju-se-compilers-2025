  .text
  .globl main
main:
  addi sp, sp, -80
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
  mv a0, s1
  slt a1, s11, a0
  slt a1, a0, s11
  seqz a1, a1
  bnez a1, while.body
  j while.end30

while.body:
  li t0, 1
  mv a2, t0
  li t0, 2
  mv a3, t0
  j while.cond2

while.cond2:
  mv a4, a3
  mv a5, a3
  mul a6, a4, a5
  mv a7, s0
  slt t5, a7, a6
  seqz t5, t5
  bnez t5, while.body7
  j while.end

while.body7:
  mv t6, s0
  mv t4, a3
  rem s8, t6, t4
  li t1, 0
  sub t0, s8, t1
  seqz s7, t0
  bnez s7, if.then
  j if.else

if.then:
  li t0, 0
  mv a2, t0
  j while.end

if.else:
  j if.end

if.end:
  mv s2, a3
  li t1, 1
  add s10, s2, t1
  mv a3, s10
  j while.cond2

while.end:
  mv s9, a2
  li t1, 1
  sub t0, s9, t1
  seqz s6, t0
  bnez s6, if.then14
  j if.else25

if.then14:
  lw t0, 12(sp)
  mv s5, t0
  mv s4, s0
  add s3, s5, s4
  sw s3, 12(sp)
  sw s0, 40(sp)
  lw t0, 40(sp)
  li t1, 10
  slt t0, t1, t0
  sw t0, 44(sp)
  lw t0, 44(sp)
  bnez t0, if.then20
  j if.else23

if.then20:
  lw t0, 0(sp)
  sw t0, 48(sp)
  lw t0, 48(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  sw t0, 0(sp)
  j if.end24

if.else23:
  j if.end24

if.end24:
  j if.end27

if.else25:
  lw t0, 0(sp)
  sw t0, 56(sp)
  lw t0, 56(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 60(sp)
  lw t0, 60(sp)
  sw t0, 0(sp)
  j if.end27

if.end27:
  sw s0, 64(sp)
  lw t0, 64(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 68(sp)
  lw t0, 68(sp)
  mv s0, t0
  j while.cond

while.end30:
  j while.cond31

while.cond31:
  lw t0, 24(sp)
  mv s3, t0
  li t1, 15
  slt s4, s3, t1
  slt s4, t1, s3
  seqz s4, s4
  bnez s4, while.body34
  j while.end54

while.body34:
  lw t0, 36(sp)
  mv s5, t0
  li t1, 2
  rem s6, s5, t1
  li t1, 0
  sub t0, s6, t1
  seqz s9, t0
  bnez s9, if.then38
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
  mv t4, t0
  li t1, 2
  div t6, t4, t1
  sub t5, s8, t6
  sw t5, 8(sp)
  j if.end46

if.end46:
  lw t0, 36(sp)
  mv a7, t0
  lw t0, 32(sp)
  mv a6, t0
  add a5, a7, a6
  sw a5, 28(sp)
  lw t0, 32(sp)
  mv a4, t0
  sw a4, 36(sp)
  lw t0, 28(sp)
  mv a3, t0
  sw a3, 32(sp)
  lw t0, 24(sp)
  mv a2, t0
  li t1, 1
  add a1, a2, t1
  sw a1, 24(sp)
  j while.cond31

while.end54:
  j while.cond55

while.cond55:
  lw t0, 16(sp)
  mv a1, t0
  lw t0, 20(sp)
  mv a2, t0
  slt a3, a2, a1
  seqz a3, a3
  bnez a3, while.body59
  j while.end73

while.body59:
  lw t0, 4(sp)
  mv a4, t0
  lw t0, 16(sp)
  mv a5, t0
  mul a6, a4, a5
  sw a6, 4(sp)
  lw t0, 16(sp)
  mv a7, t0
  li t1, 2
  rem t5, a7, t1
  li t1, 0
  sub t0, t5, t1
  seqz t6, t0
  bnez t6, if.then66
  j if.else69

if.then66:
  lw t0, 16(sp)
  mv t4, t0
  li t1, 2
  add s8, t4, t1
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
  slt t4, s8, s7
  bnez t4, if.then77
  j if.else81

if.then77:
  lw t0, 4(sp)
  mv t4, t0
  lw t0, 0(sp)
  mv s8, t0
  sub s7, t4, s8
  mv s2, s7
  j if.end93

if.else81:
  lw t0, 12(sp)
  mv s7, t0
  lw t0, 8(sp)
  mv s8, t0
  slt t4, s7, s8
  slt t4, s8, s7
  seqz t4, t4
  bnez t4, if.then85
  j if.else89

if.then85:
  lw t0, 4(sp)
  mv t4, t0
  lw t0, 0(sp)
  mv s8, t0
  add s7, t4, s8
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
  slt s7, t1, s8
  bnez s7, while.body97
  j while.end116

while.body97:
  mv t4, s2
  li t1, 3
  rem t6, t4, t1
  li t1, 0
  sub t0, t6, t1
  seqz t5, t0
  bnez t5, if.then101
  j if.else104

if.then101:
  mv a7, s2
  li t1, 2
  div a6, a7, t1
  mv s2, a6
  j if.end115

if.else104:
  mv a5, s2
  li t1, 4
  rem a4, a5, t1
  li t1, 1
  sub t0, a4, t1
  seqz a3, t0
  bnez a3, if.then108
  j if.else111

if.then108:
  mv a2, s2
  li t1, 5
  sub a1, a2, t1
  mv s2, a1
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

done:
  addi sp, sp, 80
  li a7, 93
  ecall
