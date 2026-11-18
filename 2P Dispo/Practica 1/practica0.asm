
_main:

;practica0.c,1 :: 		void main() {
;practica0.c,3 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;practica0.c,4 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;practica0.c,5 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;practica0.c,8 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;practica0.c,9 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;practica0.c,10 :: 		TRISC = 0X00;
	CLRF        TRISC+0 
;practica0.c,11 :: 		TRISD = 0X00;
	CLRF        TRISD+0 
;practica0.c,12 :: 		TRISE = 0X00;
	CLRF        TRISE+0 
;practica0.c,15 :: 		while(1)
L_main0:
;practica0.c,17 :: 		PORTB = PORTA;
	MOVF        PORTA+0, 0 
	MOVWF       PORTB+0 
;practica0.c,18 :: 		}
	GOTO        L_main0
;practica0.c,21 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
