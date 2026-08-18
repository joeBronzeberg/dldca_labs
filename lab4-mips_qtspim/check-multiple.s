.text

main:

li $s0, 12
li $s1, 46

bne $s1, $s0, NEXT
addi $s2, $0, 1
j EXIT

NEXT:
slt $t0, $s0, $s1
beq $t0, $0, NEXTNEXT

BEGIN:
slt $t0, $s0, $s1
beq $t0, $0, CHECK1

sub $s1, $s1, $s0
j BEGIN

CHECK1:
bne $s0, $s1 FAIL
addi $s2, $0, 1
j EXIT

NEXTNEXT:

BEGIN1:
slt $t0, $s1, $s0
beq $t0, $0, CHECK2

sub $s0, $s0, $s1
j BEGIN1

CHECK2:
bne $s0, $s1 FAIL
addi $s2, $0, 1
j EXIT


FAIL:
addi $s2, $0, 0

EXIT:
