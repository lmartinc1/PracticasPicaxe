' Configura los pines B.0, B.1, B.2 y B.3 como salidas
' Estos pines se usar?n para controlar los LEDs
output b.0,b.1,b.2,b.3 

' Inicia un bucle infinito
do 

    ' Ciclo FOR que cuenta desde 0 hasta 15
    ' b1 es la variable que almacena el valor actual del conteo
    for b1 = 0 to 15 
    
        ' Env?a el valor de b1 a todos los pines del puerto B
        ' Esto genera una salida en binario en los pines (B.0?B.3)
        ' Ejemplo: si b1 = 5 ? 0101 (enciende LEDs correspondientes)
        pinsb = b1 
        
        ' Pausa de 750 milisegundos (0.75 segundos)
        ' Permite ver el cambio en los LEDs lentamente
        pause 750 
        
    ' Incrementa autom?ticamente b1 y repite hasta llegar a 15
    next b1 

' Cuando termina el conteo, vuelve a iniciar desde 0
loop