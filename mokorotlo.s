.data
prompt: .asciz "Enter height: "
star:   .asciz "*"
newline:.asciz "\n"

    .text
    .globl _start
_start:
    # Prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read height
    li a7, 5
    ecall
    mv t0, a0      # n
    li t1, 1       # line counter

outer_loop:
    bgt t1, t0, done   # if line > n stop

    mv t2, x0      # star counter = 0
inner_loop:
    bge t2, t1, newline_print
    la a0, star
    li a7, 4
    ecall
    addi t2, t2, 1
    j inner_loop

newline_print:
    la a0, newline
    li a7, 4
    ecall
    addi t1, t1, 1
    j outer_loop

done:
    li a7, 10
    ecall