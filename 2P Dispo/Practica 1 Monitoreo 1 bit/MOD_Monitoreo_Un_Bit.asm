
_main:

;MOD_Monitoreo_Un_Bit.c,2 :: 		void main()
;MOD_Monitoreo_Un_Bit.c,5 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;MOD_Monitoreo_Un_Bit.c,6 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;MOD_Monitoreo_Un_Bit.c,7 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;MOD_Monitoreo_Un_Bit.c,10 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;MOD_Monitoreo_Un_Bit.c,11 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;MOD_Monitoreo_Un_Bit.c,12 :: 		TRISC = 0X00;
	CLRF        TRISC+0 
;MOD_Monitoreo_Un_Bit.c,13 :: 		TRISD = 0X00;
	CLRF        TRISD+0 
;MOD_Monitoreo_Un_Bit.c,14 :: 		TRISE = 0X00;
	CLRF        TRISE+0 
;MOD_Monitoreo_Un_Bit.c,16 :: 		while(1)
L_main0:
;MOD_Monitoreo_Un_Bit.c,18 :: 		if(PORTA.F4 == 0)
	BTFSC       PORTA+0, 4 
	GOTO        L_main2
;MOD_Monitoreo_Un_Bit.c,20 :: 		PORTB = 0b01001101;
	MOVLW       77
	MOVWF       PORTB+0 
;MOD_Monitoreo_Un_Bit.c,21 :: 		} //F IF
	GOTO        L_main3
L_main2:
;MOD_Monitoreo_Un_Bit.c,24 :: 		PORTB = 0b01111100;
	MOVLW       124
	MOVWF       PORTB+0 
;MOD_Monitoreo_Un_Bit.c,25 :: 		} // F Else
L_main3:
;MOD_Monitoreo_Un_Bit.c,27 :: 		} //F WHILE
	GOTO        L_main0
;MOD_Monitoreo_Un_Bit.c,30 :: 		} //Fin Main
L_end_main:
	GOTO        $+0
; end of _main
