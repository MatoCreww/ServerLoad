# 1. Definicion de Variables
.data

carga:  .word 65, 85, 35, 95, 45
n:      .word 5
limite: .word 80

idMax: .word 0
idMin: .word 0 

encabezado: .asciiz "------------------------------\n         SERVERLOAD\n------------------------------\n"

txtCantidad: .asciiz "Cantidad de Servidores: "
txtLimite: .asciiz "\nLimite de Alerta: "
txtPorcentaje: .asciiz "%\n"

txtEstado: .asciiz "\n----- Estado de los Servidores -----\n"
txtServidor: .asciiz "Servidor "
txtSeparador: .asciiz ": "
txtAlerta: .asciiz "% | ALERTA\n"
txtNormal: .asciiz "% | NORMAL\n"

txtResumen: .asciiz "\n----- Resumen Estadistico -----\n"

txtPromedio: .asciiz "Carga Promedio: "
txtMaximo: .asciiz "Carga Maxima: "
txtMinimo: .asciiz "Carga Minima: "

txtIdServidor: .asciiz "% (Servidor "
txtCerrar: .asciiz ")\n"

txtTotalAlertas: .asciiz "Servidores en Alerta: "
txtTotalNormales: .asciiz "Servidores Normales: "
txtDe: .asciiz " de "

txtPorcentajeAlertas: .asciiz "Porcentaje de Alertas: "

saltoLinea: .asciiz "\n"
txtFinal: .asciiz "---------------------------------------\n"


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

    # Encabezado Programa
    li $v0, 4
    la $a0, encabezado
        syscall

    # Cantidad Servidores
    li $v0, 4
    la $a0, txtCantidad
        syscall

    li $v0, 1
    move $a0, $s1
        syscall

    # Limite Alerta
    li $v0, 4
    la $a0, txtLimite
        syscall

    li $v0, 1
    move $a0, $s2
        syscall

    li $v0, 4
    la $a0, txtPorcentaje
        syscall

    # Encabezado Estado Servidores
    li $v0, 4
    la $a0, txtEstado
        syscall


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

        # Mostrar Servidor Actual
        li $v0, 4
        la $a0, txtServidor
            syscall
        
        li $v0, 1
        addi $a0, $s7, 1
            syscall
        
        li $v0, 4
        la $a0, txtSeparador
            syscall

        li $v0, 1
        move $a0, $t2
            syscall

        # Identificar Servidores en Alerta
        slt $t0, $t2, $s2
        bne $t0, $zero, estado_normal

        # Servidor en Alerta
        addi $s4, $s4, 1

        li $v0, 4
        la $a0, txtAlerta
            syscall

        j incrementar

    estado_normal:
        
        li $v0, 4
        la $a0, txtNormal
            syscall

    incrementar:

        # Incrementar el Indice
        addi $s7, $s7, 1
        j ciclo

    fin_ciclo:

        # Calcular Estadisticas
        move $a0, $s3
        move $a1, $s1

        jal calcularPromedio

        move $t3, $v0

        # Calculo Porcentaje Alertas

        li $t4, 100
        mul $t4, $s4, $t4

        div $t4, $s1
        mflo $t4

        # 5. Presentacion Resultados
        li $v0, 4
        la $a0, txtResumen
            syscall

        # Carga Promedio
        li $v0, 4
        la $a0, txtPromedio
            syscall
        
        li $v0, 1
        move $a0, $t3
            syscall

        li $v0, 4
        la $a0, txtPorcentaje
            syscall

        # Carga Maxima
        li $v0, 4
        la $a0, txtMaximo
            syscall

        li $v0, 1
        move $a0, $s5
            syscall
        
        li $v0, 4
        la $a0, txtIdServidor
            syscall

        li $v0, 1
        lw $a0, idMax
        addi $a0, $a0, 1
            syscall

        li $v0, 4
        la $a0, txtCerrar
            syscall

        # Carga Minima
        li $v0, 4
        la $a0, txtMinimo
            syscall

        li $v0, 1
        move $a0, $s6
            syscall

        li $v0, 4
        la $a0, txtIdServidor
            syscall

        li $v0, 1
        lw $a0, idMin
        addi $a0, $a0, 1
            syscall

        li $v0, 4
        la $a0, txtCerrar
            syscall

        # Servidores en Alerta
        li $v0, 4
        la $a0, txtTotalAlertas
            syscall

        li $v0, 1
        move $a0, $s4
            syscall

        li $v0, 4
        la $a0, txtDe
            syscall

        li $v0, 1
        move $a0, $s1
            syscall

        li $v0, 4
        la $a0, saltoLinea
            syscall

        #Servidores Normales
        li $v0, 4
        la $a0, txtTotalNormales
            syscall

        li $v0, 1
        sub $a0, $s1, $s4
            syscall

        li $v0, 4
        la $a0, txtDe
            syscall

        li $v0, 1
        move $a0, $s1
            syscall

        li $v0, 4
        la $a0, saltoLinea
            syscall

        # Porcentaje de Alertas
        li $v0, 4
        la $a0, txtPorcentajeAlertas
            syscall

        li $v0, 1
        move $a0, $t4
            syscall

        li $v0, 4
        la $a0, txtPorcentaje
            syscall

        # Cierre Programa
        li $v0, 4
        la $a0, txtFinal
            syscall
        


    li $v0, 10

    syscall

    calcularPromedio:

        div $a0, $a1
        mflo $v0

        jr $ra