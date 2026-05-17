' Configura el pin C.6 como entrada
' Aqu? se conectar? el interruptor (bot?n)
input c.6 

' Configura el pin C.2 como salida
' Este pin controlar? el LED
output c.2 

' Inicia un bucle infinito
do 

    ' Lee el estado l?gico del pin C.6 (0 o 1)
    ' Guarda ese valor en la variable b1
    b1 = pinc.6 

    ' Verifica si el valor le?do es 1 (hay voltaje, bot?n presionado)
    if b1 = 1 then 
        ' Activa el pin C.2 enviando 5V
        ' Esto enciende el LED
        high c.2 
    endif 

    ' Verifica si el valor le?do es 0 (no hay voltaje, bot?n suelto)
    if b1 = 0 then 
        ' Desactiva el pin C.2 (0V)
        ' Esto apaga el LED
        low c.2 
    endif 

' Repite el proceso continuamente
loop