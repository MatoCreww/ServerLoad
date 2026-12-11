#include <stdio.h>

int calcularPromedio(int total, int n) // Funcion Calcular Promedio
{
    return total / n;
}

int main()
{
    // 1. Inicializacion

    int carga[5] = {65, 85, 35, 95, 45};
    int n = 5;
    int limite = 80;

    int total = 0;
    int alertas = 0;

    int maximo = carga[0];
    int minimo = carga[0];

    int idMax = 0;
    int idMin = 0;

    int promedio;
    int porcentaje;
    int i;

    printf("---------- Server Load ----------\n");

    printf("Cantidad de Servidores: %d\n", n);
    printf("Limite de Alerta: %d%%\n", limite);

    printf("\n----- ESTADO DE LOS SERVIDORES -----\n");

    // 2. Procesamiento de Datos

    for (i = 0; i < n; i++)
    {
        total += carga[i]; // Acumulacion de los Porcentajes

        if (carga[i] > maximo) // Identificacion Carga Maxima
        {
            maximo = carga[i];
            idMax = i;
        }

        if (carga[i] < minimo) // Identificacion Carga Minima
        {
            minimo = carga[i];
            idMin = i;
        }

        if (carga[i] >= limite) // Identificacion Servidores En Alerta
        {
            alertas++;
            printf("Servidor %d: %d%% | ALERTA\n", i + 1, carga[i]);
        }
        else
        {
            printf("Servidor %d: %d%% | NORMAL\n", i + 1, carga[i]);
        }


    }

    promedio = calcularPromedio(total, n);
    porcentaje = (alertas * 100) / n;

    printf("\n----- RESUMEN ESTADISTICO -----\n");

    printf("Carga Promedio: %d%%\n", promedio);
    printf("Carga Maxima: %d%% (Servidor %d)\n", maximo, idMax + 1);
    printf("Carga Minima: %d%% (Servidor %d)\n", minimo, idMin + 1);

    printf("Servidores en Alertas: %d de %d\n", alertas, n);
    printf("Servidores Normales: %d de %d\n", n - alertas, n);
    printf("Porcentaje de Alertas: %d%%\n", porcentaje);

    printf("-------------------------------------------\n");




    return 0;
}