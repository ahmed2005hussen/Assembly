.data 

inputMessage: .asciiz "enter number: "   # Message shown to ask the user for input
outputMessage: .asciiz "\nfibonacci is : " # Message shown before printing the result

.text 

.globl main 

main: 

# -------------------------
# Print input message
# -------------------------
li $v0 , 4                # Syscall code 4: print string
la $a0 , inputMessage     # Load address of input message
syscall                   # Execute syscall

# -------------------------
# Read integer input
# -------------------------
li $v0 , 5                # Syscall code 5: read integer
syscall                   # Read input, result stored in $v0

move $a0 , $v0            # Move input value to $a0 (argument for fib function)
jal fib                   # Call fib function

# -------------------------
# Print the result
# -------------------------
move $t1 , $v0            # Save fibonacci result from $v0 into $t1

li $v0 , 4                # Syscall code 4: print string
la $a0 , outputMessage    # Load address of output message
syscall                   # Print output message

move $a0 , $t1            # Move fibonacci result to $a0

li $v0 , 1                # Syscall code 1: print integer
syscall                   # Print fibonacci value

j end                     # Jump to program end


# ==================================================
# Fibonacci function (iterative)
# Input : $a0 = n
# Output: $v0 = fib(n)
# ==================================================
fib: 

li $t0 , 0                # t0 = fib(0)
li $t1 , 1                # t1 = fib(1)
li $t3 , 2                # t3 = loop counter i = 2

add $v0 , $t0 , $t1       # v0 = fib(0) + fib(1) = fib(2)

loopStart: 

bge $t3, $a0 , endLoop   # If i >= n, exit loop

move $t0 , $v0            # t0 = previous fibonacci value

add $v0 , $v0 , $t1       # v0 = current fib + previous fib

move $t1 , $t0            # t1 = old fib value

addi $t3 , $t3 , 1        # i++

j loopStart               # Repeat loop

endLoop: 

jr $ra                    # Return to caller (main)


# -------------------------
# Program termination
# -------------------------
end:
li $v0 , 10               # Syscall code 10: exit program
syscall
