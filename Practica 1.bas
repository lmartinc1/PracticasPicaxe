#picaxe 20x2                                  ' Seleccion de PICAXE 20X2
symbol LED_ROJO     = B.5                     ' LED rojo en B.5
symbol LED_AMARILLO = B.6                     ' LED amarillo en B.6
symbol LED_VERDE    = B.7                     ' LED verde en B.7
symbol i            = b1                      ' Contador para parpadeo

output LED_ROJO, LED_AMARILLO, LED_VERDE      ' Configura LEDs como salidas

do                                            ' Bucle infinito
  high LED_ROJO                               ' Enciende rojo
  low  LED_AMARILLO                           ' Apaga amarillo
  low  LED_VERDE                              ' Apaga verde
  pause 3000                                  ' Espera 3s

  low  LED_ROJO                               ' Apaga rojo
  high LED_VERDE                              ' Enciende verde
  pause 4000                                  ' Espera 4s

  low  LED_VERDE                              ' Apaga verde
  pause 700                                   ' Espera 0.7s

  for i = 1 to 5                              ' Parpadea amarillo 5 veces
    high LED_AMARILLO                         ' Enciende amarillo
    pause 500                                 ' Espera 0.5s
    low  LED_AMARILLO                         ' Apaga amarillo
    pause 500                                 ' Espera 0.5s
  next i                                      ' Siguiente ciclo de parpadeo
loop                                          ' Repite