.text

main:

li $a0, 5;

jal factorial

li $v0 10
syscall

factorial:

addi $sp, $sp, -8
sw $ra, 4($sp)
sw $a0, 0($sp)

bne $a0, $0, RECURSIVE
addi $v0, $0, 1
j EXIT

RECURSIVE:
addi $a0, $a0, -1
jal factorial

lw $a0, 0($sp)
mul $v0, $v0, $a0
j EXIT

EXIT:
lw $ra, 4($sp)
addi $sp, $sp, 8
jr $ra