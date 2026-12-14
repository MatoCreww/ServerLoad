# ServerLoad - Datapath

# 1. Inicializacion Arreglo en Memoria

addi $s0, $zero, 0

addi $t2, $zero, 65
sw $t2, 0($s0)

addi $t2, $zero, 85
sw $t2, 4($s0)

addi $t2, $zero, 35
sw $t2, 8($s0)

addi $t2, $zero, 95
sw $t2, 12($s0)

addi $t2, $zero, 45
sw $t2, 16($s0)



# Inicializacion idMax - idMin

sw $zero, 20($s0)
sw $zero, 24($s0)

# 2. Inicilizacion Registros

addi $s1, $zero, 5
addi $s2, $zero, 80
addi $s3, $zero, 0
addi $s4, $zero, 0

lw $s5, 0($s0)
addi $s6, $s5, 0
addi $s7, $zero, 0

# Puntero Recorrer Arreglo
addi $t1, $s0, 0

# 3. Procesamiento Cargas

ciclo:
   slt $t0, $s7, $s1
   beq $t0, $zero, fin_ciclo

   lw $t2, 0($t1)
   add $s3, $s3, $t2

   # Comprobar Carga Maxima
   slt $t0, $s5, $t2
   beq $t0, $zero, comprobar_minimo

   addi $s5, $t2, 0
   sw $s7, 20($s0)

comprobar_minimo:
    slt $t0, $t2, $s6
    beq $t0, $zero, comprobar_alertas

    addi $s6, $t2, 0
    sw $s7, 24($s0)

comprobar_alertas:
    slt $t0, $t2, $s2
    beq $t0, $zero, registrar_alerta
    j incrementar

registrar_alerta:
    addi $s4, $s4, 1

incrementar:
    addi $s7, $s7, 1
    addi $t1, $t1, 4
    j ciclo

fin_ciclo:
    # Cantidad Servidores Normales
    sub $t3, $s1, $s4

































  