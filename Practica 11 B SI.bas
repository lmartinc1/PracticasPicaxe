setint %000100,%000100,C   'Activa interrupcion cuando C.2 este en 1

input C.2                  'Configura C.2 como entrada del switch
output B.6                 'Configura B.6 como salida para LED principal
output C.7                 'Configura C.7 como salida para segundo LED

low C.7                    'Apaga inicialmente el LED en C.7

do                         'Inicio del ciclo principal
    toggle B.6             'Cambia el estado del LED en B.6
    pause 150              'Espera 150 ms
loop                       'Repite indefinidamente

interrupt:                 'Rutina que se ejecuta al activar C.2
    pause 10               'Pequena pausa antirrebote del switch

    for b0 = 0 to 5        'Repite 6 veces el parpadeo
        pause 50           'Espera 50 ms
        high C.7           'Enciende el LED en C.7
        pause 50           'Espera 50 ms
        low C.7            'Apaga el LED en C.7
    next b0                'Siguiente repeticion

    setint %000100,%000100,C 'Vuelve a activar la interrupcion en C.2
    return                 'Regresa al ciclo principal