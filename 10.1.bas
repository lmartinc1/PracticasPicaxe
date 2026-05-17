' ==============================
' PICAXE 1 - ESCRIBE
' ==============================

hi2csetup i2cmaster, %10100000, i2cslow, i2cword

low c.7

main:

    ' Boton en C.0 ? guarda 30
    if pinc.0 = 1 then
        pause 50
        high c.7
        hi2cout 0,(30)
        pause 80
        low c.7
    endif

    ' Boton en C.2 ? guarda 255
    if pinc.2 = 1 then
        pause 50
        high c.7
        hi2cout 0,(255)
        pause 80
        low c.7
    endif

goto main