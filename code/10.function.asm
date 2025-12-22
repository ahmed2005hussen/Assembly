# ============================================= Function =============================================

# store your argument in $a0 , $a1 , $a2 and $a3 , if you have more inputs use stack 
# to call function use jal
# store the result in $v0 
# back to caller by using jr $ra

# ============================================== Example ==============================================

# function sum to add 2 element 

.text 

.globl main # main is the main function in our app 

main: # main label 

li $a0 , 2 # first argument 
li $a1 , 3 # second argument 

jal sum  # call the function 

# move the result to $a0 
move $a0 , $v0 

# print 
li $v0  , 1 # syscall code for printing integer 
syscall 

j end # jump to end to end the program 

sum:  # sum function 
add $v0 , $a0 , $a1 # add the two number and store the result in $v0 
jr $ra # return to the caller


end : # end label  
li $v0 , 10 # syscall code for ending the program 
syscall
