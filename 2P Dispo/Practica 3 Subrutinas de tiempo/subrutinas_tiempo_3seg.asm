
_main:

;subrutinas_tiempo_3seg.c,2 :: 		void main()
;subrutinas_tiempo_3seg.c,5 :: 		ADCON0 = 0b00001111;
	MOVLW       15
	MOVWF       ADCON0+0 
;subrutinas_tiempo_3seg.c,6 :: 		OSCCON = 0XFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;subrutinas_tiempo_3seg.c,9 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;subrutinas_tiempo_3seg.c,11 :: 		while(1)
L_main0:
;subrutinas_tiempo_3seg.c,13 :: 		PORTB = 0XFF;
	MOVLW       255
	MOVWF       PORTB+0 
;subrutinas_tiempo_3seg.c,14 :: 		DELAY_MS (3000);
	MOVLW       31
	MOVWF       R11, 0
	MOVLW       113
	MOVWF       R12, 0
	MOVLW       30
	MOVWF       R13, 0
L_main2:
	DECFSZ      R13, 1, 1
	BRA         L_main2
	DECFSZ      R12, 1, 1
	BRA         L_main2
	DECFSZ      R11, 1, 1
	BRA         L_main2
	NOP
;subrutinas_tiempo_3seg.c,15 :: 		PORTB = 0X00;
	CLRF        PORTB+0 
;subrutinas_tiempo_3seg.c,16 :: 		DELAY_MS (3000);
	MOVLW       31
	MOVWF       R11, 0
	MOVLW       113
	MOVWF       R12, 0
	MOVLW       30
	MOVWF       R13, 0
L_main3:
	DECFSZ      R13, 1, 1
	BRA         L_main3
	DECFSZ      R12, 1, 1
	BRA         L_main3
	DECFSZ      R11, 1, 1
	BRA         L_main3
	NOP
;subrutinas_tiempo_3seg.c,18 :: 		}
	GOTO        L_main0
;subrutinas_tiempo_3seg.c,21 :: 		}// F Main
L_end_main:
	GOTO        $+0
; end of _main
