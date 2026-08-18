.data

.align 2
A: .word 0, 0       
   .word -1, 2      
   .word 0, 2       
   .word -1, -1

.align 2
len: .word 4

.text

main:

    la $t0, A     

    lw $t1, 16($t0)

    lw $t2, 20($t0)

    add $s0, $t1, $t0
    
