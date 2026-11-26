
_main:

;nombre_completo.c,31 :: 		void main()
;nombre_completo.c,34 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;nombre_completo.c,35 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;nombre_completo.c,38 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;nombre_completo.c,40 :: 		while(1)
L_main0:
;nombre_completo.c,42 :: 		unsigned short CONTADOR = 0;
	CLRF        main_CONTADOR_L1+0 
;nombre_completo.c,43 :: 		for(CONTADOR = 0; CONTADOR <= 25; CONTADOR ++)
	CLRF        main_CONTADOR_L1+0 
L_main2:
	MOVF        main_CONTADOR_L1+0, 0 
	SUBLW       25
	BTFSS       STATUS+0, 0 
	GOTO        L_main3
;nombre_completo.c,45 :: 		PORTB = DIGITOS[CONTADOR];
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
;nombre_completo.c,46 :: 		DELAY_MS (100);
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
;nombre_completo.c,43 :: 		for(CONTADOR = 0; CONTADOR <= 25; CONTADOR ++)
	INCF        main_CONTADOR_L1+0, 1 
;nombre_completo.c,47 :: 		}
	GOTO        L_main2
L_main3:
;nombre_completo.c,48 :: 		}
	GOTO        L_main0
;nombre_completo.c,50 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
