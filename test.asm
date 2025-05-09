	.data
org.bytedeco.javacpp.BytePointer[address=0x7cd81046b900,position=0,limit=0,capacity=0,deallocator=null]:
	.word 137267427711256

	.data
org.bytedeco.javacpp.BytePointer[address=0x7cd81046d790,position=0,limit=0,capacity=0,deallocator=null]:
	.word 137267427711256

	.text
	.globl main
main:
	addi sp, sp, 0
mainEntry:
	; Unknown opcode 26, operand 1
	; Unknown opcode 28, operand 2
	; Unknown opcode 27, operand 1
	; Unknown opcode 27, operand 1
  add s0, t1, t2
  add s1, s0, null
	; Unknown opcode 28, operand 2
	; Unknown opcode 26, operand 1
	; Unknown opcode 28, operand 2
	; Unknown opcode 27, operand 1
	; Unknown opcode 27, operand 1
  add a3, a1, a2
	; Unknown opcode 27, operand 1
  add a5, a3, a4
	; Unknown opcode 27, operand 1
  add a7, a5, a6
	li a0, a7
	addi sp, sp, 0
	li a7, 93
	ecall
