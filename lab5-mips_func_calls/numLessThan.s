.data
A: .word 0, 0   # A[0]: {0, 0}
   .word -1, 2  # A[1]: {-1, 2}
   .word 0, 2   # A[2]: {0, 2}
   .word -1, -1 # A[3]: {-1, -1}
len: .word 4    # Length of the array

x: .space 8     # 2 integers (real and imaginary parts)

prompt: .asciiz "Enter the real and imaginary parts of the complex number:\n"
result_msg: .asciiz "Number of elements less than input: "

.text
.globl isLessThan
.globl numLessThan
.globl main

# Function: isLessThan
# Arguments:
# a0: e1 (pointer to complex)
# a1: e2 (pointer to complex)
# Returns: $v0 = 1 if e1 < e2, otherwise 0
isLessThan:
    addi $sp, $sp, -32   # Make space for saved registers and stack
    sw $ra, 28($sp)      # Save return address
    sw $s0, 24($sp)      # Save s0
    sw $s1, 20($sp)      # Save s1
    sw $s2, 16($sp)      # Save s2
    sw $s3, 12($sp)      # Save s3
    sw $s4, 8($sp)       # Save s4
    sw $s5, 4($sp)       # Save s5
    sw $s6, 0($sp)       # Save s6

    move $s0, $a0        # s0 = e1 (pointer to complex)
    lw $s1, 0($s0)       # s1 = e1.re
    lw $s2, 4($s0)       # s2 = e1.im
    lw $s3, 0($a1)       # s3 = e2.re
    lw $s4, 4($a1)       # s4 = e2.im

    blt $s1, $s3, less_than
    beq $s1, $s3, check_imaginary
    li $v0, 0
    j end_isLessThan

check_imaginary:
    blt $s2, $s4, less_than
    li $v0, 0
    j end_isLessThan

less_than:
    li $v0, 1

end_isLessThan:
    lw $ra, 28($sp)      # Restore return address
    lw $s0, 24($sp)      # Restore s0
    lw $s1, 20($sp)      # Restore s1
    lw $s2, 16($sp)      # Restore s2
    lw $s3, 12($sp)      # Restore s3
    lw $s4, 8($sp)       # Restore s4
    lw $s5, 4($sp)       # Restore s5
    lw $s6, 0($sp)       # Restore s6
    addi $sp, $sp, 32    # Restore stack pointer
    jr $ra

# Function: numLessThan
# Arguments:
# a0: elt (pointer to complex)
# a1: A (pointer to array of complex)
# a2: start
# a3: end
# Returns: $v0 = number of elements in A less than elt
numLessThan:

    move $s0, $a0        # s0 = elt (pointer to complex)
    li $s1, 0            # s1 = count

loop_start:
    bge $a2, $a3, end_loop

    sll $t0, $a2, 3      # t0 = start * sizeof(complex)
    add $t1, $a1, $t0    # t1 = base address of A + start * sizeof(complex)
    
    move $a0, $t1        # a0 = &A[start]
    move $a1, $s0        # a1 = elt
    jal isLessThan       # Call isLessThan
    move $t2, $v0        # t2 = result of isLessThan

    beqz $t2, skip_increment
    addi $s1, $s1, 1     # count++

skip_increment:
    addi $a2, $a2, 1     # start++
    j loop_start

end_loop:
    move $v0, $s1        # return count

    lw $ra, 28($sp)      # Restore return address
    lw $s0, 24($sp)      # Restore s0
    lw $s1, 20($sp)      # Restore s1
    lw $s2, 16($sp)      # Restore s2
    lw $s3, 12($sp)      # Restore s3
    lw $s4, 8($sp)       # Restore s4
    lw $s5, 4($sp)       # Restore s5
    lw $s6, 0($sp)       # Restore s6
    addi $sp, $sp, 32    # Restore stack pointer
    jr $ra

# Main function
main:
    addi $sp, $sp, -16   # Make space for saved registers and stack
    sw $ra, 16($sp)      # Save s2
    sw $a0, 12($sp)      # Save s3
    sw $a1, 8($sp)       # Save s4
    sw $a2, 4($sp)       # Save s5
    sw $a3, 0($sp)       # Save s6

    li $v0, 4
    la $a0, prompt
    syscall

    li $v0, 5
    syscall
    sw $v0, 0(x)

    li $v0, 5
    syscall
    sw $v0, 4(x)

    la $a1, A
    lw $a3, len
    li $a2, 0   

    la $a0, x     
       
    jal numLessThan
    move $t2, $v0

    li $v0, 4
    la $a0, result_msg
    syscall

    li $v0, 1
    move $a0, $t2    # Print result
    syscall

    li $v0, 10
    syscall
