
_main:

;caractere8.c,13 :: 		void main()
;caractere8.c,16 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;caractere8.c,17 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;caractere8.c,20 :: 		TRISB = 0;
	CLRF        TRISB+0 
;caractere8.c,22 :: 		while (1)
L_main0:
;caractere8.c,24 :: 		unsigned short CONTADOR = 0;
	CLRF        main_CONTADOR_L1+0 
;caractere8.c,25 :: 		for (CONTADOR == 0; CONTADOR <= 7; CONTADOR ++)
L_main2:
	MOVF        main_CONTADOR_L1+0, 0 
	SUBLW       7
	BTFSS       STATUS+0, 0 
	GOTO        L_main3
;caractere8.c,27 :: 		PORTB = DIGITOS[CONTADOR];
	MOVLW       _DIGITOS+0
	ADDWF       main_CONTADOR_L1+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(_DIGITOS+0)
	MOVWF       TBLPTR+1 
	MOVLW       0
	ADDWFC      TBLPTR+1, 1 
	MOVLW       higher_addr(_DIGITOS+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, PORTB+0
;caractere8.c,28 :: 		DELAY_MS (100);
	MOVLW       2
	MOVWF       R11, 0
	MOVLW       4
	MOVWF       R12, 0
	MOVLW       186
	MOVWF       R13, 0
L_main5:
	DECFSZ      R13, 1, 1
	BRA         L_main5
	DECFSZ      R12, 1, 1
	BRA         L_main5
	DECFSZ      R11, 1, 1
	BRA         L_main5
	NOP
;caractere8.c,25 :: 		for (CONTADOR == 0; CONTADOR <= 7; CONTADOR ++)
	INCF        main_CONTADOR_L1+0, 1 
;caractere8.c,29 :: 		} //F for
	GOTO        L_main2
L_main3:
;caractere8.c,30 :: 		}//F w
	GOTO        L_main0
;caractere8.c,31 :: 		}//F MAin
L_end_main:
	GOTO        $+0
; end of _main
