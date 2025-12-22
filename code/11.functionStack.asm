# ======================================== Function With Stack ========================================

# if the argument more than 4, so you need to add the rest of your argument in stack 

# Stack in memory, but we have pointer on it in register #sp 

# stack grow downward

# when you need to add in stack you need to reserve space to store 4 byte,stack downward, then add -4

# to pop from stack , add 4 on the $sp


# we want to do : 

# int sum(int a, int b, int c, int d, int e);

# ============================================================================================


.text

.globl main 

main:

li $a0 , 1 # store first number in a0
li $a1 , 2 # store second number in a1 
li $a2 , 3 # store 3rd number in a2 
li $a3 , 4 # store 4th number in a3 

# now we need to add th 5th in the stack 

addi $sp , $sp , -4 # -4 because we need to store 4 byte and stack downward 

# stack in memeory so we need to add number in register, then store this register into stack
 

li $t0 , 5 # add number in register 

sw $t0 , 0($sp) # store the t0 in the stack at poistion [ sp + 0 ], which is sp it self 

jal sum

#move the result into a0 to print it 

move $a0 , $v0 

li $v0 , 1 # syscall code for print integer 
syscall 

j end # jump to end 

sum: 

add $t1 , $a0 , $a1 # t1 is the sum variable -> t1 = a0 + a1 
add $t1 , $t1 , $a2 # t1 = t1 + a2 
add $t1 , $t1 , $a3 # t1 = t1 + a3

# we need to load the 5th from memory into any register 

lw $t0 , 0($sp) 

add $v0 , $t1 , $t0 # return value should be in v0 

jr $ra 

end: 

# clear stack 

addi $sp , $sp , 4 

# exit the app 

li $v0 , 10 
syscall 




