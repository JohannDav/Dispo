
_main:

;cuatro_bits.c,2 :: 		void main() {
;cuatro_bits.c,4 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;cuatro_bits.c,5 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;cuatro_bits.c,6 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;cuatro_bits.c,10 :: 		while(1){
L_main0:
;cuatro_bits.c,11 :: 		if( PORTA.F0 == 1 && PORTA.F1 == 0 && PORTA.F2 == 1 && PORTA.F3 == 0){  // PORTA == 0b00000101 && 0b00001111
	BTFSS       PORTA+0, 0 
	GOTO        L_main4
	BTFSC       PORTA+0, 1 
	GOTO        L_main4
	BTFSS       PORTA+0, 2 
	GOTO        L_main4
	BTFSC       PORTA+0, 3 
	GOTO        L_main4
L__main6:
;cuatro_bits.c,12 :: 		PORTB = 0X01;
	MOVLW       1
	MOVWF       PORTB+0 
;cuatro_bits.c,13 :: 		}//FIN IF
	GOTO        L_main5
L_main4:
;cuatro_bits.c,15 :: 		PORTB = 0X04;
	MOVLW       4
	MOVWF       PORTB+0 
;cuatro_bits.c,16 :: 		}
L_main5:
;cuatro_bits.c,20 :: 		} //FIN WHILE
	GOTO        L_main0
;cuatro_bits.c,22 :: 		}//FIN MAIN
L_end_main:
	GOTO        $+0
; end of _main
