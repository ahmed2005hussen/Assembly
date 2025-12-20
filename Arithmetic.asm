.data 

n1:  .word 3       # Define a word 'n1' initialized with value 3
n2:  .word 2       # Define a word 'n2' initialized with value 2

.text 

lw $t1 , n1        # Load the value at address 'n1' into register $t1 (3)
lw $t2 , n2        # Load the value at address 'n2' into register $t2 (2)

# add instruction -> add destination , source1 , source2
add $t3 , $t1 , $t2  # Add $t1 and $t2, store result in $t3 (3 + 2 = 5)

sub $t4 ,$t1 , $t2   # Subtract $t2 from $t1, store result in $t4 (3 - 2 = 1)

mul $t5 ,  $t1 , $t2 # Multiply $t1 by $t2, store result in $t5 (3 * 2 = 6)

mult $t1 , $t2       # Multiply $t1 by $t2, store result in HI/LO registers (3 * 2 = 6)

mfhi $t6             # Move from HI register to $t6 (HI contains high 32 bits of mult result)
mflo $t7             # Move from LO register to $t7 (LO contains low 32 bits of mult result)

sll $t0 , $t2, 1     # Shift $t2 left logically by 1 bit (equivalent to multiply by 2), store in $t0 (2 << 1 = 4)

div $t5 , $t2        # Divide $t5 by $t2 (6 / 2), quotient in LO, remainder in HI

mfhi $s0             # Move remainder (HI) from division into $s0
mflo  $s1            # Move quotient (LO) from division into $s1

# Unsigned division example using divu:
divu $t5, $t2        # Unsigned divide $t5 by $t2 (6 / 2 unsigned)
mfhi $s2             # Move remainder (HI) from unsigned division into $s2
mflo $s3             # Move quotient (LO) from unsigned division into $s3

##########################################################
# Difference between div and divu:
# 
# | Instruction | Operand Type          | Signed/Unsigned Division          |
# |-------------|----------------------|----------------------------------|
# | div         | Registers (signed)    | Signed integer division           |
# | divu        | Registers (unsigned)  | Unsigned integer division         |
#
# - div interprets operands as signed numbers (can divide negative numbers correctly)
# - divu treats operands as unsigned numbers (no sign, only positive values)
##########################################################

##########################################################
# Difference between mul and mult:
# 
# | Instruction | Operation                 | Result Storage                     | Notes                          |
# |-------------|---------------------------|----------------------------------|--------------------------------|
# | mul         | Multiply two registers     | Result stored directly in a register (rd) | Only low 32 bits of result stored (immediate use) |
# | mult        | Multiply two registers     | Result stored in special HI/LO registers  | Full 64-bit result split into HI (high) and LO (low) |
#
# - mul is simpler, result directly in a register (good for 32-bit results)
# - mult stores 64-bit product across HI and LO, need mfhi/mflo to access parts
##########################################################
