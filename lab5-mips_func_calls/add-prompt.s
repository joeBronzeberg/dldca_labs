.data
inputprompt: .asciiz "Enter the integer: "
outputprompt: .asciiz "Sum is: "


.text

main:

li $v0, 4
la $a0, inputprompt
syscall

li $v0, 5
syscall
move $s0, $v0

li $v0, 4
la $a0, inputprompt
syscall

li $v0, 5
syscall
move $s1,$v0

li $v0, 4
la $a0, outputprompt
syscall

add $a0, $s1, $s0

li $v0, 1
syscall
