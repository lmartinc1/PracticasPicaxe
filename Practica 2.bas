#picaxe 20x2                                  ' Seleccion de PICAXE 20X2
symbol LED_ROJO     = B.5                     ' LED rojo (nivel bajo)
symbol LED_AMARILLO = B.6                     ' LED amarillo (nivel medio)
symbol LED_VERDE    = B.7                     ' LED verde (nivel alto)
symbol ADC_PIN      = C.3                     ' Pin analogico del potenciometro
symbol valor        = b1                      ' Lectura ADC (0..255)

output LED_ROJO, LED_AMARILLO, LED_VERDE      ' LEDs como salidas
input  ADC_PIN                                ' ADC como entrada

do                                            ' Bucle infinito
  readadc ADC_PIN, valor                      ' Lee ADC (0..255)

  if valor < 86 then                          ' Bajo (0..85)
    high LED_ROJO                             ' Enciende rojo
    low  LED_AMARILLO                         ' Apaga amarillo
    low  LED_VERDE                            ' Apaga verde
  elseif valor < 171 then                     ' Medio (86..170)
    low  LED_ROJO                             ' Apaga rojo
    high LED_AMARILLO                         ' Enciende amarillo
    low  LED_VERDE                            ' Apaga verde
  else                                        ' Alto (171..255)
    low  LED_ROJO                             ' Apaga rojo
    low  LED_AMARILLO                         ' Apaga amarillo
    high LED_VERDE                            ' Enciende verde
  endif                                       ' Fin decision
loop                                          ' Repite	