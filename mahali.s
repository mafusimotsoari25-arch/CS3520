.data
prompt: .asciz "Enter number of cattle: "
bohali: .asciz "Not enough for bohali\n"
small:  .asciz "Small herd\n"
wealth: .asciz "Wealthy cattle owner\n"

    .text
    .globl _start
_start:
    # Prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read integer
    li a7, 5
    ecall
    mv t0, a0          # cattle count

    # Check conditions
    li t1, 4
    blt t0, t1, not_bohali   # if < 4

    li t1, 10
    blt t0, t1, small_herd   # if < 10

    j wealthy

not_bohali:
    la a0, bohali
    li a7, 4
    ecall
    j exit

small_herd:
    la a0, small
    li a7, 4
    ecall
    j exit

wealthy:
    la a0, wealth
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall