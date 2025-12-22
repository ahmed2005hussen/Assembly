.data 

array: .word 1, 2, 3, 4, 5, 6 
size: .word 6
space: .asciiz " "
newline: .asciiz "\n"
.text 


li $t0 , 20 

la $t1 , array 

add $t0 , $t0 , $t1 


# t0 -> end of the array 
# t1 -> begin of the array 


loop : 

bge $t1 , $t0 , endLoop 

lw $t2 , 0($t0) 
lw $t3, 0($t1) 


sw $t3 , 0($t0) 
sw $t2 , 0($t1) 

addi $t1 ,$t1 , 4
subi $t0 , $t0 , 4 
 
j loop 
   
endLoop: 
la $t1, array          # reset pointer to start
lw $t4, size           # counter = size

print_loop:
beq $t4, $zero, exit

lw $a0, 0($t1)
li $v0, 1              # print integer
syscall

la $a0, space
li $v0, 4              # print space
syscall

addi $t1, $t1, 4
subi $t4, $t4, 1

j print_loop

exit:
la $a0, newline
li $v0, 4
syscall

li $v0, 10
syscall

