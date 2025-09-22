.data
prompt: .asciz "Enter day number (1-7): "
error:  .asciz "Invalid day!\n"
days:   .asciz "Mantaha\nLabobeli\nLaboraro\nLabone\nLabohlano\nMoqebelo\nSontaha\n"

    .text
    .globl _start
_start:
    # Prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read day number
    li a7, 5
    ecall
    mv t0, a0

    # Check valid range (1–7)
    li t1, 1
    blt t0, t1, invalid
    li t1, 7
    bgt t0, t1, invalid

    # Jump table (t0 = day number)
    li t1, 1
    beq t0, t1, d1
    li t1, 2
    beq t0, t1, d2
    li t1, 3
    beq t0, t1, d3
    li t1, 4
    beq t0, t1, d4
    li t1, 5
    beq t0, t1, d5
    li t1, 6
    beq t0, t1, d6
    li t1, 7
    beq t0, t1, d7

d1: la a0, days       # Mantaha
    li a7, 4
    ecall
    j exit
d2: la a0, days+8     # Labobeli
    li a7, 4
    ecall
    j exit
d3: la a0, days+17    # Laboraro
    li a7, 4
    ecall
    j exit
d4: la a0, days+26    # Labone
    li a7, 4
    ecall
    j exit
d5: la a0, days+33    # Labohlano
    li a7, 4
    ecall
    j exit
d6: la a0, days+43    # Moqebelo
    li a7, 4
    ecall
    j exit
d7: la a0, days+52    # Sontaha
    li a7, 4
    ecall
    j exit

invalid:
    la a0, error
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall