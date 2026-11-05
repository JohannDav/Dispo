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
    CONFIG  CCP2MX = ON            ; CCP2 multiplexed with RC1
    CONFIG  PBADEN = OFF           ; PORTB<4:0> configured as digital I/O
    CONFIG  LPT1OSC = OFF          ; Timer1 configured for higher power
    CONFIG  MCLRE = ON             ; MCLR pin enabled

; CONFIG4L
    CONFIG  STVREN = ON            ; Stack Full/Underflow causes Reset
    CONFIG  LVP = OFF              ; Low Voltage Programming disabled
    CONFIG  ICPRT = OFF            ; ICPORT disabled
    CONFIG  XINST = OFF            ; Extended Instruction Set disabled

; CONFIG5L
    CONFIG  CP0 = OFF              ; Block 0 not code-protected
    CONFIG  CP1 = OFF              ; Block 1 not code-protected
    CONFIG  CP2 = OFF              ; Block 2 not code-protected
    CONFIG  CP3 = OFF              ; Block 3 not code-protected

; CONFIG5H
    CONFIG  CPB = ON               ; Boot Block code-protected
    CONFIG  CPD = OFF              ; Data EEPROM not code-protected

; CONFIG6L
    CONFIG  WRT0 = OFF             ; Block 0 not write-protected
    CONFIG  WRT1 = OFF             ; Block 1 not write-protected
    CONFIG  WRT2 = OFF             ; Block 2 not write-protected
    CONFIG  WRT3 = OFF             ; Block 3 not write-protected

; CONFIG6H
    CONFIG  WRTC = OFF             ; Configuration registers not write-protected
    CONFIG  WRTB = ON              ; Boot Block write-protected
    CONFIG  WRTD = OFF             ; Data EEPROM not write-protected

; CONFIG7L
    CONFIG  EBTR0 = OFF            ; Block 0 not protected from table reads
    CONFIG  EBTR1 = OFF            ; Block 1 not protected from table reads
    CONFIG  EBTR2 = OFF            ; Block 2 not protected from table reads
    CONFIG  EBTR3 = OFF            ; Block 3 not protected from table reads

; CONFIG7H
    CONFIG  EBTRB = OFF            ; Boot Block not protected from table reads


;============================================================
; INCLUSION DE LIBRERIAS Y CONFIGURACION INICIAL
;============================================================

; config statements should precede project file includes.

    ; Modificacion del multiplexor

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

    MOVLW   00000111B             ; Valor para configurar comparadores.
    MOVWF   CMCON,a               ; Configura los comparadores.

    MOVLW   11111111B             ; Valor de configuracion del oscilador.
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
;   0  0  | ROJO
;   0  1  | NATACION
;   1  0  | SPIDERMAN
;   1  1  | MEXICO
;============================================================

MAIN:

PRE_0:                            ; 00 -> ROJO
    MOVF    PORTA,W,a
    ANDLW   00000011B
    SUBLW   00000000B
    BTFSS   STATUS,2,a
    GOTO    PRE_1
    GOTO    PAL_ROJO

PRE_1:                            ; 01 -> NATACION
    MOVF    PORTA,W,a
    ANDLW   00000011B
    SUBLW   00000001B
    BTFSS   STATUS,2,a
    GOTO    PRE_2
    GOTO    PAL_NATACION

PRE_2:                            ; 10 -> SPIDERMAN
    MOVF    PORTA,W,a
    ANDLW   00000011B
    SUBLW   00000010B
    BTFSS   STATUS,2,a
    GOTO    PRE_3
    GOTO    PAL_SPIDERMAN

PRE_3:                            ; 11 -> MEXICO
    MOVF    PORTA,W,a
    ANDLW   00000011B
    SUBLW   00000011B
    BTFSS   STATUS,2,a
    GOTO    PRE_0
    GOTO    PAL_MEXICO


;============================================================
; RUTINAS PARA CADA PALABRA
; Cada caracter se muestra durante el tiempo de RET_1SEG.
;============================================================


;------------------------------------------------------------
; PALABRA: ROJO
; CANTIDAD DE CARACTERES: 4
;------------------------------------------------------------

PAL_ROJO:

    ; r
    MOVLW   0X50
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; o
    MOVLW   0X5C
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; j (aproximacion visual)
    MOVLW   0X1E
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; o
    MOVLW   0X5C
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0


;------------------------------------------------------------
; PALABRA: NATACION
; CANTIDAD DE CARACTERES: 8
;------------------------------------------------------------

PAL_NATACION:

    ; n
    MOVLW   0X54
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; A
    MOVLW   0X77
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; t
    MOVLW   0X78
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; a
    MOVLW   0X77
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; C
    MOVLW   0X39
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; I
    MOVLW   0X30
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; o
    MOVLW   0X5C
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; n
    MOVLW   0X54
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0


;------------------------------------------------------------
; PALABRA: SPIDERMAN
; CANTIDAD DE CARACTERES: 9
;------------------------------------------------------------

PAL_SPIDERMAN:

    ; S
    MOVLW   0X6D
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; P
    MOVLW   0X73
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; I
    MOVLW   0X30
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; d
    MOVLW   0X5E
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; E
    MOVLW   0X79
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; r
    MOVLW   0X50
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; M (aproximacion visual)
    MOVLW   0X79
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; A
    MOVLW   0X77
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; n
    MOVLW   0X54
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0


;------------------------------------------------------------
; PALABRA: MEXICO
; CANTIDAD DE CARACTERES: 6
;------------------------------------------------------------

PAL_MEXICO:

    ; M (aproximacion visual)
    MOVLW   0X79
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; E
    MOVLW   0X79
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; X (aproximacion visual)
    MOVLW   0X76
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; I
    MOVLW   0X30
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; C
    MOVLW   0X39
    MOVWF   PORTB,a
    CALL    RET_1SEG

    ; O
    MOVLW   0X3F
    MOVWF   PORTB,a
    CALL    RET_1SEG

    GOTO    PRE_0


;============================================================
; RETARDO DE 1 SEGUNDO
; Se conservan los valores originales del programa.
;============================================================

RET_1SEG:

    MOVLW   0X85
    MOVWF   TMR0H,a

    MOVLW   0XEE
    MOVWF   TMR0L,a

    MOVLW   10010101B
    MOVWF   T0CON,a

CICLO:
    BTFSS   INTCON,2,a
    GOTO    CICLO

    BCF     INTCON,2,a
    RETURN


;============================================================
; FIN DEL PROGRAMA
;============================================================

END