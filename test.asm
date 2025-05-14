  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 0
  mv s0, t0
  li t0, 2
  mv s1, t0
  li t0, 50
  mv a1, t0
  li t0, 0
  mv a2, t0
  li t0, 0
  mv a3, t0
  li t0, 1
  mv a4, t0
  li t0, 1
  mv a6, t0
  li t0, 0
  mv a7, t0
  li t0, 1
  mv s2, t0
  li t0, 5
  mv s3, t0
  li t0, 1
  mv s4, t0
  j while.cond

while.cond:
  mv s5, s1
  mv s6, a1
  blt s5, s6, while.body
  j while.end30

while.body:
  li t0, 1
  mv a1, t0
  li t0, 2
  mv s6, t0
  j while.cond2

while.cond2:
  mv s5, s6
  mv s7, s6
  mul s8, s5, s7
  mv s5, s1
  ble s8, s5, while.body7
  j while.end

while.body7:
  mv s7, s1
  mv s5, s6
  rem s8, s7, s5
  li t1, 0
  beq s8, t1, if.then
  j if.else

if.then:
  li t0, 0
  mv a1, t0
  j while.end

if.else:
  j if.end

if.end:
  mv s7, s6
  li t1, 1
  add s8, s7, t1
  mv s6, s8
  j while.cond2

while.end:
  mv s8, a1
  li t1, 1
  beq s8, t1, if.then14
  j if.else25

if.then14:
  mv s6, a2
  mv s8, s1
  add a1, s6, s8
  mv a2, a1
  mv a1, s1
  li t1, 10
  bgt a1, t1, if.then20
  j if.else23

if.then20:
  mv a1, s0
  li t1, 1
  add s8, a1, t1
  mv s0, s8
  j if.end24

if.else23:
  j if.end24

if.end24:
  j if.end27

if.else25:
  mv a1, s0
  li t1, 1
  sub s8, a1, t1
  mv s0, s8
  j if.end27

if.end27:
  mv a1, s1
  li t1, 1
  add s8, a1, t1
  mv s1, s8
  j while.cond

while.end30:
  j while.cond31

while.cond31:
  mv s8, a6
  li t1, 15
  blt s8, t1, while.body34
  j while.end54

while.body34:
  mv s8, a3
  li t1, 2
  rem s1, s8, t1
  li t1, 0
  beq s1, t1, if.then38
  j if.else42

if.then38:
  mv s1, a7
  mv s8, a3
  add a1, s1, s8
  mv a7, a1
  j if.end46

if.else42:
  mv a1, a7
  mv s8, a3
  li t1, 2
  div s1, s8, t1
  sub s8, a1, s1
  mv a7, s8
  j if.end46

if.end46:
  mv s8, a3
  mv s1, a4
  add a1, s8, s1
  mv a5, a1
  mv a1, a4
  mv a3, a1
  mv a1, a5
  mv a4, a1
  mv a4, a6
  li t1, 1
  add a5, a4, t1
  mv a6, a5
  j while.cond31

while.end54:
  j while.cond55

while.cond55:
  mv a6, s4
  mv a4, s3
  ble a6, a4, while.body59
  j while.end73

while.body59:
  mv a4, s2
  mv a6, s4
  mul a5, a4, a6
  mv s2, a5
  mv a5, s4
  li t1, 2
  rem a6, a5, t1
  li t1, 0
  beq a6, t1, if.then66
  j if.else69

if.then66:
  mv a6, s4
  li t1, 2
  add a5, a6, t1
  mv s4, a5
  j if.end72

if.else69:
  mv a6, s4
  li t1, 1
  add a5, a6, t1
  mv s4, a5
  j if.end72

if.end72:
  j while.cond55

while.end73:
  li t0, 0
  mv a5, t0
  mv s4, a2
  mv a6, a7
  bgt s4, a6, if.then77
  j if.else81

if.then77:
  mv a4, s2
  mv a6, s0
  sub s4, a4, a6
  mv a5, s4
  j if.end93

if.else81:
  mv s4, a2
  mv a6, a7
  blt s4, a6, if.then85
  j if.else89

if.then85:
  mv a6, s2
  mv s2, s0
  add a2, a6, s2
  mv a5, a2
  j if.end92

if.else89:
  mv a2, s0
  li t1, 2
  mul s2, a2, t1
  mv a5, s2
  j if.end92

if.end92:
  j if.end93

if.end93:
  j while.cond94

while.cond94:
  mv s2, a5
  li t1, 0
  bgt s2, t1, while.body97
  j while.end116

while.body97:
  mv s2, a5
  li t1, 3
  rem a2, s2, t1
  li t1, 0
  beq a2, t1, if.then101
  j if.else104

if.then101:
  mv a2, a5
  li t1, 2
  div s2, a2, t1
  mv a5, s2
  j if.end115

if.else104:
  mv a2, a5
  li t1, 4
  rem s2, a2, t1
  li t1, 1
  beq s2, t1, if.then108
  j if.else111

if.then108:
  mv s2, a5
  li t1, 5
  sub a2, s2, t1
  mv a5, a2
  j if.end114

if.else111:
  mv s2, a5
  li t1, 1
  sub a2, s2, t1
  mv a5, a2
  j if.end114

if.end114:
  j if.end115

if.end115:
  j while.cond94

while.end116:
  mv s2, a5
  mv a0, s2

  addi sp, sp, 0
  li a7, 93
  ecall
