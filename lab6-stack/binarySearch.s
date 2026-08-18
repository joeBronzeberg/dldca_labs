.data
.align 2
A: .word 1, 3, 10, 11, 13, 17, 20, 24
.align 2
len: .word 8

.text

main:

li $v0, 5
syscall
move $s0, $v0

la $a0, A
la $t0, len
lw $a1, 0($t0)
addi $a2, $0, 0
addi $a3, $a1, -1

jal search

move $a0, $v0
li $v0, 1
syscall

li $v0, 10
syscall

search:

addi $sp, $sp, -16
sw $ra, 12($sp)
sw $s0, 8($sp)
sw $a3, 4($sp)
sw $a2, 0($sp)

add $t0, $a2, $a3
srl $t0, $t0, 1

sll $t1, $t0, 2
add $t2, $a0, $t1
lw $t1, 0($t2)

bne $t1, $s0, IFEND
move $v0, $t0
j RETURN

IFEND:
bne $a2, $a3, IFGREATER
addi $v0, $0, -1
j RETURN

IFGREATER:
slt $t2, $s0, $t1
beq $t2, $0, LESSTHAN
move $a3, $t0
jal search
j RETURN

LESSTHAN:
addi $t0, $t0, 1
move $a2, $t0
jal search
j RETURN

RETURN:
lw $ra, 12($sp)
lw $s0, 8($sp)
lw $a3, 4($sp)
lw $a2, 0($sp)
addi $sp, $sp, 16
jr $ra
