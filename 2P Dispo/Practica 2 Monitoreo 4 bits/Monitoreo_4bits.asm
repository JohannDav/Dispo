
_main:

;Monitoreo_4bits.c,4 :: 		void main()
;Monitoreo_4bits.c,7 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;Monitoreo_4bits.c,8 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;Monitoreo_4bits.c,9 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;Monitoreo_4bits.c,12 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;Monitoreo_4bits.c,13 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;Monitoreo_4bits.c,14 :: 		TRISC = 0X00;
	CLRF        TRISC+0 
;Monitoreo_4bits.c,15 :: 		TRISD = 0X00;
	CLRF        TRISD+0 
;Monitoreo_4bits.c,16 :: 		TRISE = 0X00;
	CLRF        TRISE+0 
;Monitoreo_4bits.c,18 :: 		while(1)
L_main0:
;Monitoreo_4bits.c,20 :: 		if(PORTA.F0 == 0 && PORTA.F1 == 1 && PORTA.F2 == 1 && PORTA.F3 == 1 && PORTA.F4 == 0 && PORTA.F5 == 1 && PORTA.F6 == 0)
	BTFSC       PORTA+0, 0 
	GOTO        L_main4
	BTFSS       PORTA+0, 1 
	GOTO        L_main4
	BTFSS       PORTA+0, 2 
	GOTO        L_main4
	BTFSS       PORTA+0, 3 
	GOTO        L_main4
	BTFSC       PORTA+0, 4 
	GOTO        L_main4
	BTFSS       PORTA+0, 5 
	GOTO        L_main4
	BTFSC       PORTA+0, 6 
	GOTO        L_main4
L__main6:
;Monitoreo_4bits.c,22 :: 		PORTB = 0b00001101;
	MOVLW       13
	MOVWF       PORTB+0 
;Monitoreo_4bits.c,24 :: 		}// F IF
	GOTO        L_main5
L_main4:
;Monitoreo_4bits.c,27 :: 		PORTB = 0b00001000;
	MOVLW       8
	MOVWF       PORTB+0 
;Monitoreo_4bits.c,28 :: 		}
L_main5:
;Monitoreo_4bits.c,30 :: 		}// F w
	GOTO        L_main0
;Monitoreo_4bits.c,32 :: 		} // Fin main
L_end_main:
	GOTO        $+0
; end of _main
