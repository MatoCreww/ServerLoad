#include <stdio.h>

int main()
{
    // 1. Inicializacion

    int carga[5] = {35, 85, 65, 95, 45};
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
        }


    }

    printf("Suma Total de Cargas: %d\n", total);
    printf("Carga Maxima: %d%% (Servidor %d)\n", maximo, idMax + 1);
    printf("Carga Minima: %d%% (Servidor %d)\n", minimo, idMin + 1);
    printf("Cantidad de Servidores en Alerta: %d\n", alertas);


    return 0;
}