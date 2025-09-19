    .data
msg_in: .asciz "Digite um numero: "
msg_br: .asciz "\n"

    .text
    .globl main

main:
    
    addi a7, x0, 4
    la a0, msg_in
    ecall

    
    addi a7, x0, 5
    ecall
    addi t0, a0, 0       

loop:
    
    addi a7, x0, 1
    addi a0, t0, 0
    ecall

    
    addi a7, x0, 4
    la a0, msg_br
    ecall

   
    addi t0, t0, -1

    
    bge t0, x0, loop

fim:
    addi a7, x0, 10
    ecall
