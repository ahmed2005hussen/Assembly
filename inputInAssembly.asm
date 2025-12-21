# To take input from user: 

# Steps 
# 1. declare a variable to take the input 
# 2. load in $v0 register -> syscall of the input 
# 3. run syscall instruction 
# 4. store the result in your declared variable

# ===================================================================================================

#      	Type	| syscall code 	|  input will be stored in
#	-------	| -------------	|---------------------------
#	Integer	|	5	|		$v0 
#	-------	| -------------	|---------------------------
#	float	|	6	|		$f0
#	-------	| -------------	|---------------------------
#	String	|	8	|$a0 buffer , $a1 max length
#	-------	| -------------	|---------------------------

# ===================================================================================================


# declare a variables to take the inputs
.data 

intInput: .word 0 

floatInput: .float 0.0 

buffer: .space 50 

newLine: .asciiz "\n"

.text 

# ========================================== Integer Input ==========================================

li $v0 , 5
syscall 
sw $v0 , intInput 

# print 
lw $a0 , intInput
li $v0, 1 
syscall 

#print new line 
li $v0 , 4 
la $a0 , newLine
syscall


# ========================================== Float Input ==========================================

li $v0 , 6 
syscall 

swc1 $f0 , floatInput

# print
lwc1 $f12 , floatInput
li $v0, 2 
syscall 

#print new line 
li $v0 , 4 
la $a0 , newLine
syscall

# ========================================== String Input ==========================================

li $v0 , 8

la $a0 , buffer 
li $a1 , 50 
syscall 

#print 

li $v0 , 4 
syscall 