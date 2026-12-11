# 1. Definicion de Variables
.data

carga:  .word 65, 85, 35, 95, 45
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

    li $s7, 0 # Se Inicia Indice en 0

    # 3. Procesamiento Datos
    ciclo:
        #Condicion
        slt $t0, $s7, $s1
        beq $t0, $zero, fin_ciclo

        # Acceso al Arreglo
        sll $t1, $s7, 2
        add $t1, $s0, $t1
        lw $t2, 0($t1)

        # Acumulacion Cargas
        add $s3, $s3, $t2

        # Identificar Carga Maxima
        slt $t0, $s5, $t2
        beq $t0, $zero, comprobar_minimo

        move $s5, $t2
        sw $s7, idMax

    comprobar_minimo: 

        # Identificar Carga Minima
        slt $t0, $t2, $s6
        beq $t0, $zero, comprobar_alertas

        move $s6, $t2
        sw $s7, idMin

    comprobar_alertas:

        # Identificar Servidores en Alerta
        slt $t0, $t2, $s2
        bne $t0, $zero, incrementar

        addi $s4, $s4, 1

    incrementar:

        # Incrementar el Indice
        addi $s7, $s7, 1
        j ciclo

    fin_ciclo:

    li $v0, 10

    syscall