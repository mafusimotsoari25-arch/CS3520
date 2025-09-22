.data
msg: 
    .asciz "Hello World\n"     # null-terminated string

    .text
    .globl _start
_start:
    # Print string
    la a0, msg                 # load address of string into a0
    li a7, 4                   # ecall code 4 = print string
    ecall                      # make system call

    # Exit program
    li a7, 10                  # ecall code 10 = exit
    ecall