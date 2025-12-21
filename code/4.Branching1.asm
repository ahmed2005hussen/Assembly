# you should see the note book "3.Branching.ipynb" before this, as this an implementation 

.data 

a: .word 4 
B: .word 4
c: .word 

# ============================================== EXAMPLE ============================================== 

#	if (a == b) {    
#   	   c = 1;
#		    } 
#	else {
#         c =0;
# 	     }

.text 

# load the variables in the registers 
lw $t0 , a 
lw $t1 , B


beq $t0 , $t1 , equal # if( a == b ) go to equal label 

# else 

# set c equal to zero 
li $a0, 0  
sw $a0 , c 

j end # jumb to end label 

equal: 
	# set c = 1 
	li $a0 , 1 
	sw $a0 , c 

end : 

# print value of c , which stored in $a0 register
li $v0, 1 
syscall 

#terminate the program 
li $v0 , 10 
syscall 
