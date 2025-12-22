# =========================================== Factorial =========================================== 

# let's break it into a small problem and foucs in solve this small problem 

# 1. take the input from user
#  	to do this we need to print a message and ask him to give us a number 
#	so we need a String to store our message which is " hello enter your number to calc factorial:
#	we need to store the input in register, we will put it in $t1 

# 2. after taking the input we need do calculate the Factorial 
#	2.1 first we want understand what is the facotrial , if we said calc Factorial(5) that's means
#		1 * 2 * 3 * 4 * 5 
#	2.2 to do this we need to loop from 1 to n 
#	2.3 declare our i which starts from 1 to n 
#	2.4 we will continue the loop while( i <= n ) 
#	2.3 store 1 in register $s0 ,which include our result 
#	2.3 in each loop you need to multiplay the register $s1 in the current index 

# 3. after loop and give the result we need to print : "Factorial is : (result) 
#	3.1 to do this we need a string to store this message 

# noooooooow it seems easyyy 

.data 

inputMessage: .asciiz "hello enter your number to calc factorial: " 
outputMessage: .asciiz "\nFactorial is: "

.text 



# print the message 

li $v0 , 4 # syscall code to print string 

la $a0 , inputMessage # address for the inputMessage 

syscall 

# --------------------------------------

# take input and store it in $t1 

li $v0 , 5 # syscall code for take integer input 

syscall 

move $t1 , $v0 # move the input in $t1 

li $t0 , 1 # i 
li $s0 , 1 # result 

loop : # loop label 

	bgt $t0 , $t1 , endLoop # if(i > input) break to the endLoop
	
	mul $s0 , $s0 , $t0 # result = result * i 
	
	addi $t0 , $t0 , 1 # i = i + 1
	
	j loop # jump again to loop


endLoop	: 

# print the output message 

li $v0 , 4 

la $a0 , outputMessage 

syscall 

#print the result 

li $v0 , 1 

move $a0 , $s0

syscall 

li $v0 , 10 
syscall 






	
	










