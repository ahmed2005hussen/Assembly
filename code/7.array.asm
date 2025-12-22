.data 

array: .word 5,3,2,1,4

.text

# ======================================== try the complex way ========================================= 

# we will access the all elements and print them using normal offist 

# print array[0] 
li $v0 , 1 # syscall code for printing integer numbers 

la $t1 , array # load the address of the first element in our array in $t1 register 

lw $a0 , 0($t1) # index 0 -> array[ $t1 + 0 ] which is first element itself , and store in $a0 for print

syscall 

# print , 

li $v0 , 11 
li $a0 , ','
syscall 

#print array[1]
li $v0 , 1
lw $a0 , 4($t1) # index 1 -> array[ $t1 + 4 ] which is the second element
syscall

# print , 

li $v0 , 11 
li $a0 , ','
syscall 

#print array[2]
li $v0 , 1
lw $a0 , 8($t1) # index 2 -> array[ $t1 + 8] which is the third element
syscall

# print , 

li $v0 , 11 
li $a0 , ','
syscall 

#print array[3]
li $v0 , 1
lw $a0 , 12($t1) # index 3 -> array[ $t1 + 12] which is the 4th element
syscall

# print , 

li $v0 , 11 
li $a0 , ','
syscall 

#print array[4]
li $v0 , 1
lw $a0 , 16($t1) # index 4 -> array[ $t1 + 16] which is the 5th element
syscall

# Exit 

li $v0 , 10 

syscall 

