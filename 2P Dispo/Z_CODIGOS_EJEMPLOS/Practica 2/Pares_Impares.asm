
_main:

;Pares_Impares.c,1 :: 		void main() {
;Pares_Impares.c,2 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;Pares_Impares.c,3 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;Pares_Impares.c,4 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;Pares_Impares.c,7 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;Pares_Impares.c,8 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;Pares_Impares.c,9 :: 		TRISC = 0X00;
	CLRF        TRISC+0 
;Pares_Impares.c,10 :: 		TRISD = 0X00;
	CLRF        TRISD+0 
;Pares_Impares.c,11 :: 		TRISE = 0X00;
	CLRF        TRISE+0 
;Pares_Impares.c,14 :: 		while(1){
L_main0:
;Pares_Impares.c,15 :: 		if(PORTA.F0 == 1){
	BTFSS       PORTA+0, 0 
	GOTO        L_main2
;Pares_Impares.c,16 :: 		PORTB = 0b10101010; // 0XAA
	MOVLW       170
	MOVWF       PORTB+0 
;Pares_Impares.c,18 :: 		}
	GOTO        L_main3
L_main2:
;Pares_Impares.c,20 :: 		PORTB = 0b01010101; // 0X55
	MOVLW       85
	MOVWF       PORTB+0 
;Pares_Impares.c,21 :: 		}
L_main3:
;Pares_Impares.c,23 :: 		}
	GOTO        L_main0
;Pares_Impares.c,25 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
