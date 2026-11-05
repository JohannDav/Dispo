;============================================================
; MULTIPLEXOR DE 4 MODOS - PIC18F4550
; Lee RA1 y RA0 del PUERTO A y muestra el resultado en PORTB.
;
; SELECCION:
;   RA1 RA0 = 00 -> HEXA: 0,1,2,...,9,A,b,C,d,E,F
;   RA1 RA0 = 01 -> OCTA: 7,6,5,4,3,2,1,0
;   RA1 RA0 = 10 -> CERO: muestra solamente 0
;   RA1 RA0 = 11 -> DECI: 0,1,2,...,9
;============================================================

PROCESSOR 18F4550

;============================================================
; CONFIGURACION DEL PIC18F4550 (CONFIG COMPLETA DEL PROYECTO)
;============================================================

; CONFIG1L
    CONFIG PLLDIV = 1
    CONFIG CPUDIV = OSC1_PLL2
    CONFIG USBDIV = 2

; CONFIG1H
    CONFIG FOSC = INTOSCIO_EC
    CONFIG FCMEN = OFF
    CONFIG IESO = OFF

; CONFIG2L
    CONFIG PWRT = ON
    CONFIG BOR = OFF
    CONFIG BORV = 3
    CONFIG VREGEN = ON

; CONFIG2H
    CONFIG WDT = OFF
    CONFIG WDTPS = 32768

; CONFIG3H
    CONFIG CCP2MX = ON
    CONFIG PBADEN = OFF
    CONFIG LPT1OSC = OFF
    CONFIG MCLRE = ON

; CONFIG4L
    CONFIG STVREN = ON
    CONFIG LVP = OFF
    CONFIG ICPRT = OFF
    CONFIG XINST = OFF

; CONFIG5L
    CONFIG CP0 = OFF
    CONFIG CP1 = OFF
    CONFIG CP2 = OFF
    CONFIG CP3 = OFF

; CONFIG5H
    CONFIG CPB = ON
    CONFIG CPD = OFF

; CONFIG6L
    CONFIG WRT0 = OFF
    CONFIG WRT1 = OFF
    CONFIG WRT2 = OFF
    CONFIG WRT3 = OFF

; CONFIG6H
    CONFIG WRTC = OFF
    CONFIG WRTB = ON
    CONFIG WRTD = OFF

; CONFIG7L
    CONFIG EBTR0 = OFF
    CONFIG EBTR1 = OFF
    CONFIG EBTR2 = OFF
    CONFIG EBTR3 = OFF

; CONFIG7H
    CONFIG EBTRB = OFF

#include <xc.inc>

;============================================================
; DECLARACION DE VARIABLES
;============================================================

PSECT udata_acs
    datoA: DS 1              ; Variable auxiliar disponible para retardos repetidos.
    datoB: DS 1              ; Variable auxiliar disponible para futuras modificaciones.

CON EQU 0X0D                ; Contador/indice de la tabla (se conserva la direccion de clase).

;============================================================
; VECTOR DE RESET
;============================================================

PSECT CODE,RELOC=2,ABS
ORG 0X00                    ; Direccion inicial del vector de reset.
REINICIO:
    GOTO INICIO             ; Al reiniciar el PIC, brinca a la configuracion.

;============================================================
; CONFIGURACION DE PUERTOS Y REGISTROS
;============================================================

PSECT CODE,RELOC=2
ORG 0X20                    ; Deja libre el espacio de los vectores de interrupcion.

INICIO:
    CLRF    ADCON0,a        ; Limpia ADCON0 para iniciar el modulo ADC.
    MOVLW   0X0F            ; Valor para dejar los canales analogicos como digitales.
    MOVWF   ADCON1,a        ; Aplica la configuracion digital.
    MOVLW   00000111B       ; Valor para deshabilitar los comparadores.
    MOVWF   CMCON,a         ; Configura los comparadores.

    MOVLW   11111111B       ; Valor de configuracion del oscilador (8 bits).
    MOVWF   OSCCON,a        ; Configura el oscilador interno.

    MOVLW   00001111B       ; RA0-RA3 = entradas; RA4-RA7 = salidas.
    MOVWF   TRISA,a         ; 1 = entrada / 0 = salida.
    CLRF    PORTA,a         ; Limpia el latch del puerto A.

    MOVLW   00000000B       ; Todos los bits en 0.
    MOVWF   TRISB,0         ; Configura todo PORTB como salida.
    CLRF    PORTB,a         ; Inicia PORTB en cero (display apagado).

    GOTO MAIN               ; Pasa al selector de los cuatro modos.

;============================================================
; TABLA DE CONVERSION PARA DISPLAY DE 7 SEGMENTOS
;
; PARA CAMBIAR LOS CARACTERES:
;   Modifica los valores RETLW, conservando su orden.
;   Cada RETLW representa un caracter.
;   Orden actual: 0,1,2,3,4,5,6,7,8,9,A,b,C,d,E,F.
;
; IMPORTANTE PARA LOS LIMITES:
;   El indice de esta tabla avanza de 2 en 2 en los modos.
;   LIMITE = 2 x (cantidad de caracteres - 1).
;   Ejemplo: 16 caracteres -> 2 x 15 = 30 = 00011110B.
;============================================================

TABLA:
    ADDWF   PCL,F,a         ; Usa W como indice para saltar al RETLW elegido.
    RETLW   0X3F            ; Caracter 0.
    RETLW   0X06            ; Caracter 1.
    RETLW   0X5B            ; Caracter 2.
    RETLW   0X4F            ; Caracter 3.
    RETLW   0X66            ; Caracter 4.
    RETLW   0X6D            ; Caracter 5.
    RETLW   0X7D            ; Caracter 6.
    RETLW   0X47            ; Caracter 7 (se conserva el patron de clase).
    RETLW   0X7F            ; Caracter 8.
    RETLW   0X67            ; Caracter 9.
    RETLW   0X77            ; Caracter A.
    RETLW   0X7C            ; Caracter b.
    RETLW   0X39            ; Caracter C.
    RETLW   0X5E            ; Caracter d.
    RETLW   0X79            ; Caracter E.
    RETLW   0X71            ; Caracter F.

;============================================================
; SELECTOR DE MODOS
; ANDLW 00000011B deja solamente RA1 y RA0.
; SUBLW compara el valor leido con la combinacion esperada.
; Si son iguales, Z=1; BTFSS STATUS,2 salta la siguiente linea.
;============================================================

MAIN:
PRE_0:
    MOVF    PORTA,W,a       ; Lee PORTA y copia su contenido a W.
    ANDLW   00000011B       ; Conserva RA1 y RA0; ignora los demas bits.
    SUBLW   00000000B       ; Comprueba si RA1:RA0 = 00.
    BTFSS   STATUS,2,a      ; Si Z=1, salta el siguiente GOTO.
    GOTO    PRE_1           ; Si no es 00, prueba la combinacion 01.
    GOTO    HEXA            ; Si es 00, entra al modo hexadecimal.

PRE_1:
    MOVF    PORTA,W,a       ; Vuelve a leer PORTA.
    ANDLW   00000011B       ; Conserva unicamente RA1 y RA0.
    SUBLW   00000001B       ; Comprueba si RA1:RA0 = 01.
    BTFSS   STATUS,2,a      ; Si Z=1, salta el siguiente GOTO.
    GOTO    PRE_2           ; Si no es 01, prueba la combinacion 10.
    GOTO    OCTA            ; Si es 01, entra al modo octal.

PRE_2:
    MOVF    PORTA,W,a       ; Vuelve a leer PORTA.
    ANDLW   00000011B       ; Conserva unicamente RA1 y RA0.
    SUBLW   00000010B       ; Comprueba si RA1:RA0 = 10.
    BTFSS   STATUS,2,a      ; Si Z=1, salta el siguiente GOTO.
    GOTO    PRE_3           ; Si no es 10, prueba la combinacion 11.
    GOTO    CERO            ; Si es 10, entra al modo que muestra cero.

PRE_3:
    MOVF    PORTA,W,a       ; Vuelve a leer PORTA.
    ANDLW   00000011B       ; Conserva unicamente RA1 y RA0.
    SUBLW   00000011B       ; Comprueba si RA1:RA0 = 11.
    BTFSS   STATUS,2,a      ; Si Z=1, salta el siguiente GOTO.
    GOTO    PRE_0           ; Si no coincide, vuelve a revisar desde el inicio.
    GOTO    DECI            ; Si es 11, entra al modo decimal.

;============================================================
; MODO HEXADECIMAL: 0 HASTA F (16 CARACTERES)
;
; PARA CAMBIAR LA CANTIDAD:
;   1. Cuenta cuantos RETLW quieres mostrar: N.
;   2. Calcula LIMITE = 2 x (N - 1).
;   3. Cambia el valor de SUBLW de este modo.
;   4. Asegurate de tener N RETLW en TABLA.
;   Ejemplo actual: N=16 -> limite=30 -> 00011110B.
;============================================================

HEXA:
    CLRF    CON,a           ; Inicia el indice en 0 (primer RETLW de TABLA).

MAIN_HEX:
    MOVF    CON,W,a         ; Pasa el indice actual a W.
    CALL    TABLA           ; Busca el patron del caracter en TABLA.
    MOVWF   PORTB,a         ; Envia el patron al display por PORTB.
    CALL    RET_1SEG        ; Espera el tiempo configurado antes de avanzar.

    MOVF    CON,W,a         ; Recupera el indice para revisar si llego al final.
    SUBLW   00011110B       ; LIMITE HEXA: 30 = 2 x (16 - 1). CAMBIAR SI CAMBIA N.
    BTFSS   STATUS,2,a      ; Si ya llego al limite (Z=1), salta INCRE.
    GOTO    INCRE           ; Si aun no llega, incrementa el indice.
    GOTO    PRE_0           ; Si llego a F, vuelve a revisar el selector.

INCRE:
    INCF    CON,F,a         ; Incrementa el indice una unidad.
    INCF    CON,F,a         ; Incrementa otra unidad: avanza al siguiente RETLW.
    GOTO    MAIN_HEX        ; Regresa para mostrar el siguiente caracter.

;============================================================
; MODO OCTAL: 7 HASTA 0 (8 CARACTERES)
;
; PARA CAMBIAR EL RECORRIDO:
;   CON inicia en 0x0E porque el indice 14 corresponde al 7.
;   Se resta 2 para ir al RETLW anterior.
;   El final es 0 porque corresponde al primer RETLW (cero).
;============================================================

OCTA:
    MOVLW   0X0E            ; Indice inicial 14: corresponde al caracter 7.
    MOVWF   CON,a           ; Guarda el indice inicial.

MAIN_OCT:
    MOVF    CON,W,a         ; Copia el indice actual a W.
    CALL    TABLA           ; Obtiene el patron del numero.
    MOVWF   PORTB,a         ; Muestra el numero en el display.
    CALL    RET_1SEG        ; Espera antes de mostrar el siguiente.

    MOVF    CON,W,a         ; Copia el indice para comprobar si ya llego a cero.
    SUBLW   0X00            ; Compara el indice con 0.
    BTFSS   STATUS,2,a      ; Si Z=1, ya llego al cero y salta DECRE.
    GOTO    DECRE           ; Si no llego al cero, sigue disminuyendo.
    GOTO    PRE_0           ; Si llego al cero, vuelve al selector.

DECRE:
    DECF    CON,F,a         ; Decrementa una unidad.
    DECF    CON,F,a         ; Decrementa otra: retrocede al RETLW anterior.
    GOTO    MAIN_OCT        ; Muestra el siguiente numero descendente.

;============================================================
; MODO CERO: MUESTRA SOLAMENTE EL CARACTER 0
;============================================================

CERO:
    CLRF    CON,a           ; Indice 0: primer caracter de TABLA.
    MOVF    CON,W,a         ; Copia el indice a W.
    CALL    TABLA           ; Obtiene el patron del cero.
    MOVWF   PORTB,a         ; Muestra el cero en el display.
    CALL    RET_1SEG        ; Mantiene el cero visible durante el retardo.
    GOTO    PRE_0            ; Vuelve a revisar si cambio el selector.

;============================================================
; MODO DECIMAL: 0 HASTA 9 (10 CARACTERES)
;
; PARA CAMBIAR LA CANTIDAD:
;   LIMITE = 2 x (N - 1).
;   Ejemplo actual: N=10 -> 2 x 9 = 18 = 00010010B.
;   Cambia el SUBLW de abajo si modificas N y agrega/retira
;   las entradas RETLW necesarias en TABLA.
;============================================================

DECI:
    CLRF    CON,a           ; Inicia desde el primer caracter (0).

MAIN_DEC:
    MOVF    CON,W,a         ; Copia el indice actual a W.
    CALL    TABLA           ; Obtiene el patron del numero.
    MOVWF   PORTB,a         ; Muestra el numero en el display.
    CALL    RET_1SEG        ; Espera antes de avanzar.

    MOVF    CON,W,a         ; Recupera el indice para compararlo con el limite.
    SUBLW   00010010B       ; LIMITE DECIMAL: 18 = 2 x (10 - 1). CAMBIAR SI CAMBIA N.
    BTFSS   STATUS,2,a      ; Si ya llego al limite (Z=1), salta INCRE_1.
    GOTO    INCRE_1         ; Si aun no llega, incrementa el indice.
    GOTO    PRE_0           ; Si llego al 9, vuelve a revisar el selector.

INCRE_1:
    INCF    CON,F,a         ; Incrementa una unidad.
    INCF    CON,F,a         ; Incrementa otra: pasa al siguiente RETLW.
    GOTO    MAIN_DEC        ; Regresa para mostrar el siguiente numero.

;============================================================
; SUBRUTINA DE RETARDO
; Se conservan los valores del ejemplo del profesor.
; El tiempo real depende del reloj efectivo y de la configuracion
; de TMR0; no se debe asumir que es exactamente 1 segundo sin
; verificar esos parametros.
;============================================================

RET_1SEG:
    MOVLW   0X85            ; Precarga para la parte alta de TMR0.
    MOVWF   TMR0H,a         ; Carga TMR0H.
    MOVLW   0XEE            ; Precarga para la parte baja de TMR0.
    MOVWF   TMR0L,a         ; Carga TMR0L.
    MOVLW   10010101B       ; Configuracion de TMR0 usada en clase.
    MOVWF   T0CON,a         ; Configura/activa el temporizador.

CICLO:
    BTFSS   INTCON,2,a      ; Revisa TMR0IF, bandera de desbordamiento.
    GOTO    CICLO           ; Si la bandera es 0, continua esperando.
    BCF     INTCON,2,a      ; Limpia la bandera para la siguiente llamada.
    RETURN                  ; Regresa a la instruccion despues del CALL.

;============================================================
; FIN DEL PROGRAMA
;============================================================

END
