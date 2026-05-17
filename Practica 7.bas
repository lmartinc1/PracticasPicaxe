' Configura la frecuencia del PICAXE a 16 MHz
' Esto permite una mejor generaci?n de sonido
setfreq m16 

' Etiqueta principal del programa
main: 

    ' Bucle FOR que se repite 3 veces (de 0 a 2)
    ' Se usa para generar una secuencia de sonidos cortos
    for b1 = 0 to 2 
    
        ' Genera un sonido en el pin B.7
        ' (110 = tono/frecuencia, 30 = duraci?n)
        sound B.7,(110,30) 
        
        ' Pausa corta de 50 ms
        ' Separa los sonidos
        pause 50 
        
        ' Genera otro sonido corto en el mismo pin
        sound B.7,(110,30) 
        
        ' Pausa un poco m?s larga (150 ms)
        ' Da efecto de ritmo en la secuencia
        pause 150 
        
    ' Fin del ciclo FOR, repite 3 veces en total
    next b1 

    ' Genera un sonido un poco m?s largo
    ' Cambia la duraci?n para diferenciarlo del anterior
    sound B.7,(110,35) 
    
    ' Pausa de 250 ms
    pause 250 

    ' Genera un sonido largo
    ' Duraci?n mayor para marcar el final de la secuencia
    sound B.7,(110,80) 
    
    ' Pausa antes de repetir todo el ciclo
    pause 250 

' Regresa al inicio del programa (bucle infinito)
goto main