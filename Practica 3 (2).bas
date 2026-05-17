setfreq m16           ' Configura la frecuencia del PICAXE a 16 MHz

do                    ' Inicia un ciclo infinito para que el programa se repita continuamente

    readadc b.6, b1   ' Lee el valor analogico en el pin B.6
                      ' Ese valor normalmente va de 0 a 255 y se guarda en la variable b1

    pwm b.7, b1, 15   ' Genera una se?al PWM en el pin B.7
                      ' b1 controla el ciclo de trabajo de la se?al
                      ' 15 define el periodo, ayudando a que el LED tenga mejor brillo

loop                  ' Termina el ciclo y vuelve a empezar desde DO