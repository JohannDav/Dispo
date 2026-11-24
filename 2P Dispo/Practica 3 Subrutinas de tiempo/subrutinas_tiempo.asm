
_main:

;subrutinas_tiempo.c,2 :: 		void main() {
;subrutinas_tiempo.c,4 :: 		ADCON0 = 0X0F;
	MOVLW       15
	MOVWF       ADCON0+0 
;subrutinas_tiempo.c,5 :: 		OSCCON = 0XFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;subrutinas_tiempo.c,8 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;subrutinas_tiempo.c,11 :: 		while (1)
L_main0:
;subrutinas_tiempo.c,13 :: 		PORTB = 0b00010000;
	MOVLW       16
	MOVWF       PORTB+0 
;subrutinas_tiempo.c,14 :: 		DELAY_MS (1000000);
	MOVLW       40
	MOVWF       R10, 0
	MOVLW       163
	MOVWF       R11, 0
	MOVLW       1
	MOVWF       R12, 0
	MOVLW       32
	MOVWF       R13, 0
L_main2:
	DECFSZ      R13, 1, 1
	BRA         L_main2
	DECFSZ      R12, 1, 1
	BRA         L_main2
	DECFSZ      R11, 1, 1
	BRA         L_main2
	DECFSZ      R10, 1, 1
	BRA         L_main2
	NOP
;subrutinas_tiempo.c,15 :: 		PORTB = 0X00;
	CLRF        PORTB+0 
;subrutinas_tiempo.c,16 :: 		DELAY_MS (1000000);
	MOVLW       40
	MOVWF       R10, 0
	MOVLW       163
	MOVWF       R11, 0
	MOVLW       1
	MOVWF       R12, 0
	MOVLW       32
	MOVWF       R13, 0
L_main3:
	DECFSZ      R13, 1, 1
	BRA         L_main3
	DECFSZ      R12, 1, 1
	BRA         L_main3
	DECFSZ      R11, 1, 1
	BRA         L_main3
	DECFSZ      R10, 1, 1
	BRA         L_main3
	NOP
;subrutinas_tiempo.c,19 :: 		} //F W
	GOTO        L_main0
;subrutinas_tiempo.c,21 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
