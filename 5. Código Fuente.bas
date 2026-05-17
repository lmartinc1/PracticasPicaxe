symbol temperatura = b1								' La variable temperatura usara el registro b1

pause 2000										' Espera 2 segundos antes de comenzar

do											' Bucle principal del programa

  readtemp C.1, temperatura							' Lee la temperatura del sensor conectado en C.1

  sertxd ("La temperatura es: ", #temperatura, " C", 13, 10)	' Muestra en el terminal el valor de la temperatura en grados Celsius

  pause 1000									' Espera 1 segundo antes de repetir

loop											' Repite el proceso continuamente