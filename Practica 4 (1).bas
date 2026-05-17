input c.2          ' Configura el pin C.2 como entrada para leer el estado del switch
output b.7         ' Configura el pin B.7 como salida para controlar el LED

do                  ' Inicia un ciclo infinito para revisar constantemente el switch

    if pinc.2 = 1 then      ' Verifica si en el pin C.2 hay un nivel alto (switch activado)
        pause 200           ' Espera 200 milisegundos para evitar rebotes del switch

        if pinc.2 = 1 then  ' Vuelve a comprobar que el switch siga activado despues de la pausa
            toggle b.7      ' Cambia el estado de la salida B.7: si estaba apagada la enciende, y si estaba encendida la apaga

            do                          ' Inicia un ciclo de espera
            loop while pinc.2 = 1       ' Mantiene la espera mientras el switch siga activado, para evitar multiples cambios seguidos
        endif               ' Finaliza la segunda condicion

    endif               ' Finaliza la primera condicion

loop                ' Regresa al inicio del ciclo para seguir monitoreando el switch