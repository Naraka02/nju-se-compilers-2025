  .text
  .globl main
main:
  addi sp, sp, -208
mainEntry:
  li t0, 5
  sw t0, 0(sp)
  li t0, 10
  sw t0, 4(sp)
  li t0, 0
  sw t0, 8(sp)
  li t0, 1
  sw t0, 12(sp)
  lw t0, 0(sp)
  sw t0, 16(sp)
  lw t0, 16(sp)
  li t1, 10
  slt t0, t1, t0
  sw t0, 20(sp)
  lw t0, 20(sp)
  bnez t0, if.then
  j if.else22

if.then:
  lw t0, 4(sp)
  sw t0, 28(sp)
  lw t0, 28(sp)
  sw t0, 24(sp)
  lw t0, 8(sp)
  sw t0, 36(sp)
  lw t0, 36(sp)
  sw t0, 32(sp)
  lw t0, 12(sp)
  sw t0, 44(sp)
  lw t0, 44(sp)
  sw t0, 40(sp)
  j while.cond

while.cond:
  lw t0, 24(sp)
  sw t0, 48(sp)
  lw t0, 48(sp)
  li t1, 100
  slt t0, t0, t1
  sw t0, 52(sp)
  lw t0, 52(sp)
  bnez t0, while.body
  j while.end

while.body:
  lw t0, 0(sp)
  sw t0, 56(sp)
  lw t0, 32(sp)
  sw t0, 60(sp)
  lw t0, 56(sp)
  lw t1, 60(sp)
  add t0, t0, t1
  sw t0, 64(sp)
  lw t0, 64(sp)
  sw t0, 32(sp)
  lw t0, 32(sp)
  sw t0, 68(sp)
  lw t0, 68(sp)
  li t1, 2
  rem t0, t0, t1
  sw t0, 72(sp)
  lw t0, 72(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 76(sp)
  lw t0, 76(sp)
  bnez t0, if.then10
  j if.else

if.then10:
  lw t0, 40(sp)
  sw t0, 80(sp)
  li t0, 2
  lw t1, 80(sp)
  mul t0, t0, t1
  sw t0, 84(sp)
  lw t0, 84(sp)
  sw t0, 40(sp)
  j if.end19

if.else:
  lw t0, 32(sp)
  sw t0, 88(sp)
  lw t0, 24(sp)
  sw t0, 92(sp)
  lw t0, 88(sp)
  lw t1, 92(sp)
  add t0, t0, t1
  sw t0, 96(sp)
  lw t0, 96(sp)
  sw t0, 24(sp)
  lw t0, 40(sp)
  sw t0, 100(sp)
  lw t0, 100(sp)
  li t1, 50
  slt t0, t1, t0
  sw t0, 104(sp)
  lw t0, 104(sp)
  bnez t0, if.then17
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
  lw t0, 32(sp)
  sw t0, 108(sp)
  lw t0, 108(sp)
  sw t0, 8(sp)
  lw t0, 40(sp)
  sw t0, 112(sp)
  lw t0, 112(sp)
  sw t0, 12(sp)
  j if.end51

if.else22:
  li t0, 0
  sw t0, 116(sp)
  j while.cond23

while.cond23:
  lw t0, 116(sp)
  sw t0, 120(sp)
  lw t0, 120(sp)
  li t1, 5
  slt t0, t0, t1
  sw t0, 124(sp)
  lw t0, 124(sp)
  bnez t0, while.body26
  j while.end50

while.body26:
  lw t0, 8(sp)
  sw t0, 128(sp)
  lw t0, 4(sp)
  sw t0, 132(sp)
  lw t0, 128(sp)
  lw t1, 132(sp)
  sub t0, t0, t1
  sw t0, 136(sp)
  lw t0, 136(sp)
  sw t0, 8(sp)
  lw t0, 8(sp)
  sw t0, 140(sp)
  lw t0, 140(sp)
  li t1, -1
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 144(sp)
  lw t0, 144(sp)
  bnez t0, if.then31
  j if.else34

if.then31:
  lw t0, 12(sp)
  sw t0, 148(sp)
  li t0, 3
  lw t1, 148(sp)
  add t0, t0, t1
  sw t0, 152(sp)
  lw t0, 152(sp)
  sw t0, 12(sp)
  j if.end42

if.else34:
  lw t0, 8(sp)
  sw t0, 156(sp)
  lw t0, 156(sp)
  li t1, -2
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 160(sp)
  lw t0, 160(sp)
  bnez t0, if.then37
  j if.else40

if.then37:
  lw t0, 12(sp)
  sw t0, 164(sp)
  lw t0, 164(sp)
  li t1, 1
  sub t0, t0, t1
  sw t0, 168(sp)
  lw t0, 168(sp)
  sw t0, 12(sp)
  j if.end41

if.else40:
  li t0, 0
  sw t0, 12(sp)
  j if.end41

if.end41:
  j if.end42

if.end42:
  lw t0, 12(sp)
  sw t0, 172(sp)
  lw t0, 172(sp)
  li t1, 0
  sub t0, t0, t1
  seqz t0, t0
  sw t0, 176(sp)
  lw t0, 176(sp)
  bnez t0, if.then45
  j if.else46

if.then45:
  li t0, 5
  sw t0, 116(sp)
  j if.end47

if.else46:
  j if.end47

if.end47:
  lw t0, 116(sp)
  sw t0, 180(sp)
  lw t0, 180(sp)
  li t1, 1
  add t0, t0, t1
  sw t0, 184(sp)
  lw t0, 184(sp)
  sw t0, 116(sp)
  j while.cond23

while.end50:
  j if.end51

if.end51:
  lw t0, 8(sp)
  sw t0, 188(sp)
  lw t0, 12(sp)
  sw t0, 192(sp)
  lw t0, 188(sp)
  lw t1, 192(sp)
  add t0, t0, t1
  sw t0, 196(sp)
  lw a0, 196(sp)

done:
  addi sp, sp, 208
  li a7, 93
  ecall
