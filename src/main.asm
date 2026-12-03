# 1. Definicion de Variables
.data

carga:  .word 35, 85, 65, 95, 45
n:      .word 5
limite: .word 80

idMax: .word 0
idMin: .word 0 

# 2. Inicializacion de Registros
.text
.globl main

main:
    la $s0, carga
    lw $s1, n 
    lw $s2, limite

    li $s3, 0
    li $s4, 0

    lw $s5, 0($s0)
    move $s6, $s5

    li $s7, 0

    li $v0, 10
    syscall