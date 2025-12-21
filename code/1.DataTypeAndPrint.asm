# data type 

# 	.word -> integer allocates in 4 bytes(1 word ) -> 32 bits 

#	.half -> integer allocates in 2 bytes(half word) -> 16 bits 	

#	.byte -> charachters allocate 1 byte ,  ex:  (65 = A)  

#	.space -> allocate empty space , ex: .sapce 100 -> 100 bytes 

#	.asciiz -> strings with null terminated string "\0"

#	.ascii 	-> strings without null terminated string 


# =================================================================================================

# ====================================== INTEGER DECLARATION ======================================

.data # this section for declare a variables stores in the memory 
 
 numberInWord: .word 9 # 9 is the integer we want to store in the memory in variable numberInWord 
 
 numberInHalfWord: .half 6
 
 # ====================================== DOUBLE DECLARATION ======================================

.data # this section for declare a variables stores in the memory 
 
 doubleNumber: .double 1.1 
 
 # ====================================== FLOAT DECLARATION ======================================

.data # this section for declare a variables stores in the memory 
 
 floatNumber: .float 2.3 
 
 # ====================================== STRING DECLARATION ======================================
 
 stringWithTerminator: .asciiz "ahmed" # store in this form (" ahmed'\0' ")
	
 stirngWithoutTerminator: .ascii "hussein" # store in this form (" hussein " ) 
 
 newLine: .asciiz "\n"
 
 # ====================================== CHAR DECLARATION ======================================
 
 char: .byte 'A' # single byte initalized to ASCII value of 'A' which is '65' 
 
 
# =================================================================================================
 
 
 # ======================================== PRINT IN MIPS ========================================
 
 # to print in mips we will use the ' syscall ' instraction 
 
 # to use this instraction you should put the syscall code in ' $v0 ' register, to make syscall know
 # what it should do
 
 # you should also load your variable in a specific register, we will know which register in table 
 
 # 	Code 	| 	function 	|	register to store
 #	-------	|------	-------	-------	|------------------------
 #	  4	|	Print String	|	$a0 				
 #	-------	|------	-------	-------	|------------------------
 #	  1	|	Print Integer	|	$a0 				
 #	-------	|------	-------	-------	|------------------------
 #	  11	|	Print char	|	$a0 				
 #	-------	|------	-------	-------	|------------------------
 #	  2	|	Print float	|	$f12 				
 #	-------	|------	-------	-------	|------------------------
 #	  3	|	Print doulbe	|	$f12
 
  	
# =================================================================================================

						
 # ========================================== TRY PRINT ==========================================
 
 # STEPS: 
 # 1. load the syscall code in '$v0' register
 # 2. load the variable in there specific register 
 # 3. run the syscall instruction  
 
.text # to write to a code to be executed 

# print string 

#load the syscall code in $v0 register
li $v0 , 4 

#load the addres of 'stringWithTerminator' in the $a0 register
la $a0 , stringWithTerminator

# run the syscall instruction 
syscall

#print new line 
li $v0 , 4 
la $a0 , newLine
syscall

# -----------------

# pring Integer 

li $v0 , 1
lw $a0 , numberInWord 
syscall  

#print new line 
li $v0 , 4 
la $a0 , newLine
syscall

# -----------------

# print float 
li $v0 , 2
lwc1 $f12 , floatNumber
syscall 

#print new line 
li $v0 , 4 
la $a0 , newLine
syscall

# -----------------

# print double 
li $v0 , 3
l.d $f12 , doubleNumber
syscall 
 
#print new line 
li $v0 , 4 
la $a0 , newLine
syscall

# -----------------
          
#print char
li $v0 , 11  
lb $a0 , char 
syscall
