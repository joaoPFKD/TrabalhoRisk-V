    .data
msg_input: .asciz "Digite sua idade: "
msg_sim:   .asciz "Pode estagiar\n"
msg_nao:   .asciz "Nao pode estagiar\n"

    .text
    .globl main

main:
    
    addi a7, x0, 4
    la a0, msg_input
    ecall

    
    addi a7, x0, 5
    ecall
    addi t0, a0, 0       

    
    addi t1, x0, 16
    blt t0, t1, menor    

maior_ou_igual:
    addi a7, x0, 4
    la a0, msg_sim
    ecall
    j fim

menor:
    addi a7, x0, 4
    la a0, msg_nao
    ecall

fim:
    addi a7, x0, 10
    ecall
