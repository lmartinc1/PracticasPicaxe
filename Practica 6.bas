servo b.7,75
' Inicializa el servomotor conectado en la salida B.7
' y lo coloca en una posicion inicial de 75

b2 = 75
' Guarda en la variable b2 la posicion inicial del servo

main:
' Etiqueta principal del programa

if b2 < 225 then
' Si la posicion actual es menor que 225, sigue avanzando

    servopos b.7,b2
    ' Mueve el servomotor en B.7 a la posicion guardada en b2

    pause 200
    ' Espera 200 milisegundos para que el servo tenga tiempo de moverse

    b2 = b2 + 10
    ' Aumenta la posicion en 10 para el siguiente movimiento

endif
' Fin de la condicion

if b2 >= 225 then
' Si la posicion sobrepasa 225, reinicia el recorrido

    servopos b.7,75
    ' Regresa el servomotor a la posicion inicial 75

    pause 200
    ' Espera 200 milisegundos

    b2 = 75
    ' Reinicia la variable b2 a 75

endif
' Fin de la segunda condicion

goto main
' Regresa al inicio del programa y repite el proceso continuamente