
_main:

;ej_subrutinas_tiempo.c,2 :: 		void main() {
;ej_subrutinas_tiempo.c,4 :: 		ADCON0 = 0X0F;
	MOVLW       15
	MOVWF       ADCON0+0 
;ej_subrutinas_tiempo.c,5 :: 		OSCCON = 0XFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;ej_subrutinas_tiempo.c,8 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;ej_subrutinas_tiempo.c,10 :: 		while (1)
L_main0:
;ej_subrutinas_tiempo.c,12 :: 		PORTB = 0xFF;
	MOVLW       255
	MOVWF       PORTB+0 
;ej_subrutinas_tiempo.c,13 :: 		DELAY_MS (1000);
	MOVLW       11
	MOVWF       R11, 0
	MOVLW       38
	MOVWF       R12, 0
	MOVLW       93
	MOVWF       R13, 0
L_main2:
	DECFSZ      R13, 1, 1
	BRA         L_main2
	DECFSZ      R12, 1, 1
	BRA         L_main2
	DECFSZ      R11, 1, 1
	BRA         L_main2
	NOP
	NOP
;ej_subrutinas_tiempo.c,14 :: 		PORTB = 0X00;
	CLRF        PORTB+0 
;ej_subrutinas_tiempo.c,15 :: 		DELAY_MS (1000);
	MOVLW       11
	MOVWF       R11, 0
	MOVLW       38
	MOVWF       R12, 0
	MOVLW       93
	MOVWF       R13, 0
L_main3:
	DECFSZ      R13, 1, 1
	BRA         L_main3
	DECFSZ      R12, 1, 1
	BRA         L_main3
	DECFSZ      R11, 1, 1
	BRA         L_main3
	NOP
	NOP
;ej_subrutinas_tiempo.c,17 :: 		} //Fin while
	GOTO        L_main0
;ej_subrutinas_tiempo.c,19 :: 		} //F Main
L_end_main:
	GOTO        $+0
; end of _main
