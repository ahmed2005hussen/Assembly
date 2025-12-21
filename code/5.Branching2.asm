# this is another example 

.data

a: .word 3
B: .word 5

c: .word 

.text 

#if (a < b) {
#  c = 1;
#} 
#else{
#c =0
# }

.text 

lw $t0 , a 
lw $t1 , B  

# if ( a < b ) set in $t2 1 else set 0 
slt $t2 , $t0 , $t1


# if( $t2 != 0 ) jump to the greater label 
beq $t2 , $zero , greater 

# store the result in c which is ( c = 1 ) 
sw $t2 , c 
	
# print the value of c 
li $v0 , 1 
lw $a0 , c 

syscall 

# jump to the end section 
j end 

greater: 
	# store the result in c which is ( c = 0 ) 
	sw $t2 , c 
	
	# print the value of c 
	li $v0 , 1 
	lw $a0 , c 
	syscall 
	
end : 
	# exit the program 
	li $v0 , 10 
	syscall



