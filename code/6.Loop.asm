.data 

sum: .word 0 
i : .word 1 

#int sum = 0;
#int i = 1;
#while (i <= 5)
#{    
#sum +=i;
#i++;
#}

.text 

# load vairables in registers
lw $t0 , sum 
lw $t1 , i 

# loop label 
loop : 

# check if the i > 5 we will go to the loopEnd 
bgt $t1 , 5 , loopEnd


add $t0 , $t0 , $t1 # sum = sum + i 
addi $t1 , $t1 , 1 # i = i + 1 

j loop # jump again to loop 

loopEnd: 

 # exit 
 li $v0 , 10 
 syscall  


