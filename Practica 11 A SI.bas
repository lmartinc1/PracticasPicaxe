#picaxe 20X2

'----------- Configuraci?n -----------
input B.0          ' Entrada para interrupci?n por hardware
output B.6         ' LED principal
output C.7         ' LED de interrupci?n

low B.6
low C.7

' Habilita interrupci?n en pin B.1 (seg?n m?scara usada)
hintsetup %100010

' Activa bandera de interrupci?n
setintflags %000010,%000010


'----------- Programa principal ----------
main:
do
    toggle B.6     ' Parpadea LED principal
    pause 150
loop


'----------- Rutina de interrupci?n ----------
interrupt:
pause 10           ' Antirrebote

for b0 = 0 to 5
    high C.7
    pause 50
    low C.7
    pause 50
next b0

' Limpia bandera de interrupci?n
hInt1Flag = 0

' Rearma interrupci?n
hintsetup %100010
setintflags %000010,%000010

return