.data 

array: .word 5,3,2,1,4
length: .word 5
index : .word 0  
.text 

la $t0 , array # load the address of the first element
lw $t1 , length # load the length
lw $t2 , index # the index in the array 

loop: 

beq $t1 , $t2 , endLoop # if index = 5 , go to the end of the loop 

# else 

li $v0 , 1 # syscall code for printing integer numbers 
lw $a0 , 0($t0) # index 0 -> array[ $t1 + 0 ] which is first element itself , and store in $a0 for print
syscall 

# print , 

li $v0 , 11 
li $a0 , ','
syscall 

addi $t0, $t0, 4 # increase address by 4 which mean go to the next element in the array 
addi $t2, $t2, 1 # increase index by 1 

j loop # jump to loop label again 

endLoop: 

# exit
li $v0 , 10 
syscall 
