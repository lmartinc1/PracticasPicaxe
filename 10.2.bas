' ==============================
' PICAXE 2 - LEE
' ==============================

hi2csetup i2cmaster, %10100000, i2cslow, i2cword

main:

    ' Boton en C.0 ? leer EEPROM
    if pinc.0 = 1 then
        pause 50

        hi2cin 0,(w1)

        ' Si el valor es 255 ? parpadea LED
        if w1 = 255 then
            for b2 = 0 to 30
                toggle b.6
                pause 150
            next b2
        endif

    endif

goto main