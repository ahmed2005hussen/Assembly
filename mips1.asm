.data 

x: .word -8 
y: .word -2 

.text 

lw $t0 , x 
lw $t1 , y 


div $t0 , $t1 #  t0 / t1 -> 9 / 4  => HI = 1 , LO = 2 


mflo $t3 
mfhi $t4 
