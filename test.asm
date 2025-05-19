  .data
x:
  .word 56

  .data
y:
  .word 98

  .text
  .globl main
main:
  addi sp, sp, -256      # prologue
mainEntry:
  la t0, x
  lw t0, 0(t0)
  mv s3, t0
  mv t0, s3
  mv t4, t0
  la t0, y
  lw t0, 0(t0)
  mv t5, t0
  mv t0, t5
  mv s3, t0
  # 循环回边 - 确保循环变量状态一致
  sw t4, 252(sp)
  sw s3, 256(sp)
  sw t5, 260(sp)
  sw s3, 264(sp)
  j loop_cond0
loop_cond0:
  mv s4, s3
  mv t0, s4
  li t1, 0
  # 处理比较条件: ne
  xor t2, t0, t1
  snez t2, t2
  sw t2, 268(sp)
  mv t0, s4
  li t1, 0
  # 处理比较条件: ne
  xor t2, t0, t1
  snez t2, t2
  sw t2, 272(sp)
  mv t0, t5
  sw t0, 276(sp)
  lw t0, 276(sp)
  beqz t0, done2
  j loop_body1
loop_body1:
  mv t5, t4
  mv s4, s3
  mv t0, t5
  mv t1, s4
  # 处理比较条件: sgt
  sgt t2, t0, t1
  sw t2, 280(sp)
  mv t0, t5
  li t1, 0
  # 处理比较条件: ne
  xor t2, t0, t1
  snez t2, t2
  sw t2, 284(sp)
  mv t0, s4
  sw t0, 288(sp)
  lw t0, 288(sp)
  beqz t0, if_false4
  j if_true3
done2:
  mv s4, t4
  mv t0, s4
  mv s3, t0
  mv t4, s3
  mv a0, t4
  addi sp, sp, 296       # epilogue
  li a7, 93
  ecall
if_true3:
  mv s4, t4
  mv t5, s3
  mv t0, s4
  mv t1, t5
  sub t0, t0, t1
  mv s5, t0
  mv t0, s5
  mv t4, t0
  # if/else分支结束后跳转到if_end
  j if_end5
if_false4:
  mv s4, s3
  mv t5, t4
  mv t0, s4
  mv t1, t5
  sub t0, t0, t1
  mv t6, t0
  mv t0, t6
  mv s3, t0
  # if/else分支结束后跳转到if_end
  j if_end5
if_end5:
  # 循环回边 - 确保循环变量状态一致
  j loop_cond0