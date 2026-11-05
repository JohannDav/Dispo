;============================================================
; PIC18F4550 CONFIGURATION BIT SETTINGS
;============================================================

; Assembly source line config statements

; CONFIG1L
    CONFIG  PLLDIV = 1            ; PLL Prescaler Selection bits
    CONFIG  CPUDIV = OSC1_PLL2    ; System Clock Postscaler Selection bits
    CONFIG  USBDIV = 2            ; USB Clock Selection bit

; CONFIG1H
    CONFIG  FOSC = INTOSCIO_EC    ; Internal oscillator, port function on RA6
    CONFIG  FCMEN = OFF           ; Fail-Safe Clock Monitor disabled
    CONFIG  IESO = OFF            ; Oscillator Switchover mode disabled

; CONFIG2L
    CONFIG  PWRT = ON             ; Power-up Timer enabled
    CONFIG  BOR = OFF             ; Brown-out Reset disabled
    CONFIG  BORV = 3              ; Brown-out Reset Voltage
    CONFIG  VREGEN = ON           ; USB Voltage Regulator enabled

; CONFIG2H
    CONFIG  WDT = OFF             ; Watchdog Timer disabled
    CONFIG  WDTPS = 32768         ; Watchdog Timer Postscale

; CONFIG3H
    CONFIG  CCP2MX = ON           ; CCP2 multiplexed with RC1
    CONFIG  PBADEN = OFF          ; PORTB<4:0> configured as digital I/O
    CONFIG  LPT1OSC = OFF         ; Timer1 configured for higher power
    CONFIG  MCLRE = ON            ; MCLR pin enabled

; CONFIG4L
    CONFIG  STVREN = ON           ; Stack Full/Underflow causes Reset
    CONFIG  LVP = OFF             ; Low Voltage Programming disabled
    CONFIG  ICPRT = OFF           ; ICPORT disabled
    CONFIG  XINST = OFF           ; Extended Instruction Set disabled

; CONFIG5L
    CONFIG  CP0 = OFF             ; Block 0 not code-protected
    CONFIG  CP1 = OFF             ; Block 1 not code-protected
    CONFIG  CP2 = OFF             ; Block 2 not code-protected
    CONFIG  CP3 = OFF             ; Block 3 not code-protected

; CONFIG5H
    CONFIG  CPB = ON              ; Boot Block code-protected
    CONFIG  CPD = OFF             ; Data EEPROM not code-protected

; CONFIG6L
    CONFIG  WRT0 = OFF            ; Block 0 not write-protected
    CONFIG  WRT1 = OFF            ; Block 1 not write-protected
    CONFIG  WRT2 = OFF            ; Block 2 not write-protected
    CONFIG  WRT3 = OFF            ; Block 3 not write-protected

; CONFIG6H
    CONFIG  WRTC = OFF            ; Configuration registers not write-protected
    CONFIG  WRTB = ON             ; Boot Block write-protected
    CONFIG  WRTD = OFF            ; Data EEPROM not write-protected

; CONFIG7L
    CONFIG  EBTR0 = OFF           ; Block 0 not protected from table reads
    CONFIG  EBTR1 = OFF           ; Block 1 not protected from table reads
    CONFIG  EBTR2 = OFF           ; Block 2 not protected from table reads
    CONFIG  EBTR3 = OFF           ; Block 3 not protected from table reads

; CONFIG7H
    CONFIG  EBTRB = OFF           ; Boot Block not protected from table reads


;============================================================
; INCLUSION DE LIBRERIAS Y CONFIGURACION INICIAL
;============================================================

; config statements should precede project file includes.

    ; Modificacion del multiplexor probada en simulacion

#include <xc.inc>

    PSECT   CODE,RELOC=2
    ORG     0X20                  ; Salto del vector de interrupcion


;============================================================
; INICIALIZACION DE PUERTOS Y REGISTROS
;============================================================

INICIO:
    CLRF    ADCON0,a              ; Limpia ADCON0.
    MOVLW   0X0F                  ; Carga 0x0F en W.
    MOVWF   ADCON1,a              ; Configura los canales como digitales.

    MOVLW   00000111B             ; Carga el valor para configurar comparadores.
    MOVWF   CMCON,a               ; Configura los comparadores.

    MOVLW   11111111B             ; Carga el valor de configuracion del oscilador.
    MOVWF   OSCCON,a              ; Configura el oscilador interno.

    MOVLW   00001111B             ; RA0-RA3 como entradas.
    MOVWF   TRISA,a               ; RA4-RA7 como salidas.

    CLRF    PORTA,a               ; Limpia el puerto A.

    MOVLW   00000000B             ; Todos los bits en cero.
    MOVWF   TRISB,0               ; Configura todos los pines de PORTB como salidas.

    CLRF    PORTB,a               ; Limpia el puerto B.

    GOTO    MAIN                  ; Salta al selector de modos.


;============================================================
; SELECTOR DE LAS CUATRO OPCIONES
;
; RA1 RA0 | PALABRA
;   0  0  | ROSA
;   0  1  | NATACION
;   1  0  | THOR
;   1  1  | BRAZIL
;
; ANDLW 00000011B conserva solamente RA1 y RA0.
; SUBLW realiza la comparacion mediante una resta.
; BTFSS STATUS,2 comprueba la bandera Z.
;============================================================

MAIN:

PRE_0:                          ; 00 -> ROSA
    MOVF    PORTA,W,a            ; Lee el contenido del puerto A.
    ANDLW   00000011B            ; Conserva unicamente RA1 y RA0.
    SUBLW   00000000B            ; Comprueba si la seleccion es 00.
    BTFSS   STATUS,2,a           ; Si Z=1, salta la siguiente instruccion.
    GOTO    PRE_1                ; Si no coincide, revisa la siguiente opcion.
    GOTO    PAL_ROSA             ; Si coincide, muestra ROSA.


PRE_1:                          ; 01 -> NATACION
    MOVF    PORTA,W,a            ; Lee el contenido del puerto A.
    ANDLW   00000011B            ; Conserva unicamente RA1 y RA0.
    SUBLW   00000001B            ; Comprueba si la seleccion es 01.
    BTFSS   STATUS,2,a           ; Si Z=1, salta la siguiente instruccion.
    GOTO    PRE_2                ; Si no coincide, revisa la siguiente opcion.
    GOTO    PAL_NATACION         ; Si coincide, muestra NATACION.


PRE_2:                          ; 10 -> THOR
    MOVF    PORTA,W,a            ; Lee el contenido del puerto A.
    ANDLW   00000011B            ; Conserva unicamente RA1 y RA0.
    SUBLW   00000010B            ; Comprueba si la seleccion es 10.
    BTFSS   STATUS,2,a           ; Si Z=1, salta la siguiente instruccion.
    GOTO    PRE_3                ; Si no coincide, revisa la siguiente opcion.
    GOTO    PAL_THOR             ; Si coincide, muestra THOR.


PRE_3:                          ; 11 -> BRAZIL
    MOVF    PORTA,W,a            ; Lee el contenido del puerto A.
    ANDLW   00000011B            ; Conserva unicamente RA1 y RA0.
    SUBLW   00000011B            ; Comprueba si la seleccion es 11.
    BTFSS   STATUS,2,a           ; Si Z=1, salta la siguiente instruccion.
    GOTO    PRE_0                ; Si no coincide, vuelve al inicio.
    GOTO    PAL_BRAZIL           ; Si coincide, muestra BRAZIL.


;============================================================
; RUTINAS PARA CADA PALABRA
; Los valores enviados a PORTB representan los segmentos
; que deben encenderse para formar cada caracter.
; Cada CALL RET_1SEG mantiene visible el caracter un tiempo.
;============================================================


;------------------------------------------------------------
; PALABRA: ROSA
; CANTIDAD DE CARACTERES: 4
;------------------------------------------------------------

PAL_ROSA:

    ; r (0X50)
    MOVLW   0X50
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; o (0X5C)
    MOVLW   0X5C
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; S (0X6D)
    MOVLW   0X6D
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; A (0X77)
    MOVLW   0X77
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0                ; Al terminar, vuelve a revisar las entradas.


;------------------------------------------------------------
; PALABRA: NATACION
; CANTIDAD DE CARACTERES: 8
;------------------------------------------------------------

PAL_NATACION:

    ; n (0X54)
    MOVLW   0X54
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; A (0X77)
    MOVLW   0X77
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; t (0X78)
    MOVLW   0X78
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; a (0X5F / 0X77)
    MOVLW   0X77
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; C (0X39)
    MOVLW   0X39
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; I (0X30)
    MOVLW   0X30
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; o (0X5C)
    MOVLW   0X5C
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; n (0X54)
    MOVLW   0X54
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0                ; Al terminar, vuelve a revisar las entradas.


;------------------------------------------------------------
; PALABRA: THOR
; CANTIDAD DE CARACTERES: 4
;------------------------------------------------------------

PAL_THOR:

    ; t (0X78)
    MOVLW   0X78
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; h (0X74)
    MOVLW   0X74
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; o (0X5C)
    MOVLW   0X5C
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; r (0X50)
    MOVLW   0X50
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0                ; Al terminar, vuelve a revisar las entradas.


;------------------------------------------------------------
; PALABRA: BRAZIL
; CANTIDAD DE CARACTERES: 6
;------------------------------------------------------------

PAL_BRAZIL:

    ; b (0X7C)
    MOVLW   0X7C
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; r (0X50)
    MOVLW   0X50
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; A (0X77)
    MOVLW   0X77
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; Z (0X5B)
    MOVLW   0X5B
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; I (0X30)
    MOVLW   0X30
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; L (0X38)
    MOVLW   0X38
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0                ; Al terminar, vuelve a revisar las entradas.


;============================================================
; RETARDO DE 1 SEGUNDO
; Se conservan los valores originales del programa.
;============================================================

RET_1SEG:

    MOVLW   0X85                 ; Carga el valor alto de la precarga.
    MOVWF   TMR0H,a              ; Guarda el valor en TMR0H.

    MOVLW   0XEE                 ; Carga el valor bajo de la precarga.
    MOVWF   TMR0L,a              ; Guarda el valor en TMR0L.

    MOVLW   10010101B             ; Configuracion del temporizador TMR0.
    MOVWF   T0CON,a              ; Configura y activa TMR0.


;------------------------------------------------------------
; ESPERA HASTA QUE TMR0 TERMINE SU CONTEO
;------------------------------------------------------------

CICLO:
    BTFSS   INTCON,2,a           ; Comprueba la bandera TMR0IF.
    GOTO    CICLO                ; Si sigue en 0, continua esperando.

    BCF     INTCON,2,a           ; Limpia la bandera de desbordamiento.
    RETURN                       ; Regresa a la instruccion despues del CALL.


;============================================================
; FIN DEL PROGRAMA
;============================================================

END