
_main:

;ej_Monitoreo_4bits.c,2 :: 		void main()
;ej_Monitoreo_4bits.c,5 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;ej_Monitoreo_4bits.c,6 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;ej_Monitoreo_4bits.c,7 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;ej_Monitoreo_4bits.c,10 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;ej_Monitoreo_4bits.c,11 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;ej_Monitoreo_4bits.c,12 :: 		TRISC = 0X00;
	CLRF        TRISC+0 
;ej_Monitoreo_4bits.c,13 :: 		TRISD = 0X00;
	CLRF        TRISD+0 
;ej_Monitoreo_4bits.c,14 :: 		TRISE = 0X00;
	CLRF        TRISE+0 
;ej_Monitoreo_4bits.c,16 :: 		while(1)
L_main0:
;ej_Monitoreo_4bits.c,18 :: 		if(PORTA.F0 == 1 && PORTA.F1 == 0 && PORTA.F2 == 1 && PORTA.F3 == 0)
	BTFSS       PORTA+0, 0 
	GOTO        L_main4
	BTFSC       PORTA+0, 1 
	GOTO        L_main4
	BTFSS       PORTA+0, 2 
	GOTO        L_main4
	BTFSC       PORTA+0, 3 
	GOTO        L_main4
L__main6:
;ej_Monitoreo_4bits.c,20 :: 		PORTB = 0b01011001;
	MOVLW       89
	MOVWF       PORTB+0 
;ej_Monitoreo_4bits.c,21 :: 		}
	GOTO        L_main5
L_main4:
;ej_Monitoreo_4bits.c,24 :: 		PORTB = 0b00010001;
	MOVLW       17
	MOVWF       PORTB+0 
;ej_Monitoreo_4bits.c,25 :: 		}
L_main5:
;ej_Monitoreo_4bits.c,27 :: 		} // F while
	GOTO        L_main0
;ej_Monitoreo_4bits.c,30 :: 		} // F Main
L_end_main:
	GOTO        $+0
; end of _main
