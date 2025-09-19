    .data
msg_l1:   .asciz "Digite o lado 1: "
msg_l2:   .asciz "Digite o lado 2: "
msg_l3:   .asciz "Digite o lado 3: "
msg_val:  .asciz "Triangulo valido\n"
msg_inv:  .asciz "Triangulo invalido\n"

    .text
    .globl main

main:
    # --- lê lado 1 ---
    addi a7, x0, 4
    la a0, msg_l1
    ecall
    addi a7, x0, 5
    ecall
    addi t0, a0, 0       

    
    addi a7, x0, 4
    la a0, msg_l2
    ecall
    addi a7, x0, 5
    ecall
    addi t1, a0, 0       

   
    addi a7, x0, 4
    la a0, msg_l3
    ecall
    addi a7, x0, 5
    ecall
    addi t2, a0, 0       

    
    add t3, t0, t1
    ble t3, t2, invalido

    
    add t3, t0, t2
    ble t3, t1, invalido

    
    add t3, t1, t2
    ble t3, t0, invalido

valido:
    addi a7, x0, 4
    la a0, msg_val
    ecall
    j fim

invalido:
    addi a7, x0, 4
    la a0, msg_inv
    ecall

fim:
    addi a7, x0, 10
    ecall
