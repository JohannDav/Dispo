
_main:

;Monitoreo_Un_Bit.c,2 :: 		void main() {
;Monitoreo_Un_Bit.c,4 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;Monitoreo_Un_Bit.c,5 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;Monitoreo_Un_Bit.c,6 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;Monitoreo_Un_Bit.c,9 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;Monitoreo_Un_Bit.c,10 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;Monitoreo_Un_Bit.c,11 :: 		TRISC = 0X00;
	CLRF        TRISC+0 
;Monitoreo_Un_Bit.c,12 :: 		TRISD = 0X00;
	CLRF        TRISD+0 
;Monitoreo_Un_Bit.c,13 :: 		TRISE = 0X00;
	CLRF        TRISE+0 
;Monitoreo_Un_Bit.c,15 :: 		while(1)
L_main0:
;Monitoreo_Un_Bit.c,17 :: 		if(PORTA.F2 == 1)
	BTFSS       PORTA+0, 2 
	GOTO        L_main2
;Monitoreo_Un_Bit.c,19 :: 		PORTB = 0b01101010;
	MOVLW       106
	MOVWF       PORTB+0 
;Monitoreo_Un_Bit.c,20 :: 		}// F IF
	GOTO        L_main3
L_main2:
;Monitoreo_Un_Bit.c,23 :: 		PORTB = 0b00000001;
	MOVLW       1
	MOVWF       PORTB+0 
;Monitoreo_Un_Bit.c,24 :: 		}// F ELSE
L_main3:
;Monitoreo_Un_Bit.c,26 :: 		} //F WHILE
	GOTO        L_main0
;Monitoreo_Un_Bit.c,28 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
