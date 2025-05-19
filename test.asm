  .text
  .globl main
main:
  addi sp, sp, 0
mainEntry:
  li t0, 5
  mv t4, t0
  li t0, 10
  mv s0, t0
  li t0, 0
  mv s1, t0
  li t0, 1
  mv s2, t0
  mv s3, t4
  li t1, 10
  slt s4, t1, s3
  bnez s4, if.then
  j if.else22

if.then:
  mv s3, s0
  mv s4, s3
  mv s5, s1
  mv s3, s5
  mv s6, s2
  mv s5, s6
  j while.cond

while.cond:
  mv s6, s4
  li t1, 100
  slt s7, s6, t1
  bnez s7, while.body
  j while.end

while.body:
  mv s8, t4
  mv s9, s3
  add s10, s8, s9
  mv s3, s10
  mv s11, s3
  li t1, 2
  rem a0, s11, t1
  li t1, 0
  sub t0, a0, t1
  seqz a1, t0
  bnez a1, if.then10
  j if.else

if.then10:
  mv a2, s5
  li t0, 2
  mul a3, t0, a2
  mv s5, a3
  j if.end19

if.else:
  mv a4, s3
  mv a5, s4
  add a6, a4, a5
  mv s4, a6
  mv a7, s5
  li t1, 50
  slt t5, t1, a7
  bnez t5, if.then17
  j if.else18

if.then17:
  j while.end

if.else18:
  j if.end

if.end:
  j if.end19

if.end19:
  j while.cond

while.end:
  mv t5, s3
  mv s1, t5
  mv t5, s5
  mv s2, t5
  j if.end51

if.else22:
  li t0, 0
  mv t5, t0
  j while.cond23

while.cond23:
  mv s5, t5
  li t1, 5
  slt s3, s5, t1
  bnez s3, while.body26
  j while.end50

while.body26:
  mv a7, s1
  mv a6, s0
  sub a5, a7, a6
  mv s1, a5
  mv a4, s1
  li t1, -1
  sub t0, a4, t1
  seqz a3, t0
  bnez a3, if.then31
  j if.else34

if.then31:
  mv a2, s2
  li t0, 3
  add a1, t0, a2
  mv s2, a1
  j if.end42

if.else34:
  mv a0, s1
  li t1, -2
  sub t0, a0, t1
  seqz s11, t0
  bnez s11, if.then37
  j if.else40

if.then37:
  mv s10, s2
  li t1, 1
  sub s9, s10, t1
  mv s2, s9
  j if.end41

if.else40:
  li t0, 0
  mv s2, t0
  j if.end41

if.end41:
  j if.end42

if.end42:
  mv s8, s2
  li t1, 0
  sub t0, s8, t1
  seqz s7, t0
  bnez s7, if.then45
  j if.else46

if.then45:
  li t0, 5
  mv t5, t0
  j if.end47

if.else46:
  j if.end47

if.end47:
  mv s6, t5
  li t1, 1
  add s4, s6, t1
  mv t5, s4
  j while.cond23

while.end50:
  j if.end51

if.end51:
  mv s4, s1
  mv s1, s2
  add s2, s4, s1
  mv a0, s2

done:
  addi sp, sp, 0
  li a7, 93
  ecall
