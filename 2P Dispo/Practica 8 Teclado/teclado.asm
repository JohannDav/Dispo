
_LeerTeclado:

;teclado.c,39 :: 		unsigned short LeerTeclado()
;teclado.c,43 :: 		for(f = 0; f < 4; f++)
	CLRF        R4 
L_LeerTeclado0:
	MOVLW       4
	SUBWF       R4, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado1
;teclado.c,45 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado.c,46 :: 		LATB = 0x00;
	CLRF        LATB+0 
;teclado.c,49 :: 		TRISB = 0xFF ^ (1 << f);
	MOVF        R4, 0 
	MOVWF       R1 
	MOVLW       1
	MOVWF       R0 
	MOVF        R1, 0 
L__LeerTeclado14:
	BZ          L__LeerTeclado15
	RLCF        R0, 1 
	BCF         R0, 0 
	ADDLW       255
	GOTO        L__LeerTeclado14
L__LeerTeclado15:
	MOVLW       255
	XORWF       R0, 0 
	MOVWF       TRISB+0 
;teclado.c,51 :: 		Delay_ms(2);
	MOVLW       6
	MOVWF       R12, 0
	MOVLW       48
	MOVWF       R13, 0
L_LeerTeclado3:
	DECFSZ      R13, 1, 1
	BRA         L_LeerTeclado3
	DECFSZ      R12, 1, 1
	BRA         L_LeerTeclado3
	NOP
;teclado.c,54 :: 		for(c = 0; c < 4; c++)
	CLRF        R5 
L_LeerTeclado4:
	MOVLW       4
	SUBWF       R5, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado5
;teclado.c,56 :: 		if((PORTB & (0x10 << c)) == 0)
	MOVF        R5, 0 
	MOVWF       R2 
	MOVLW       16
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__LeerTeclado16:
	BZ          L__LeerTeclado17
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__LeerTeclado16
L__LeerTeclado17:
	MOVF        R0, 0 
	ANDWF       PORTB+0, 0 
	MOVWF       R2 
	MOVLW       0
	ANDWF       R1, 0 
	MOVWF       R3 
	MOVLW       0
	XORWF       R3, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__LeerTeclado18
	MOVLW       0
	XORWF       R2, 0 
L__LeerTeclado18:
	BTFSS       STATUS+0, 2 
	GOTO        L_LeerTeclado7
;teclado.c,58 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado.c,59 :: 		return f * 4 + c + 1;
	MOVF        R4, 0 
	MOVWF       R0 
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R0, 1 
	BCF         R0, 0 
	MOVF        R5, 0 
	ADDWF       R0, 1 
	INCF        R0, 1 
	GOTO        L_end_LeerTeclado
;teclado.c,60 :: 		}
L_LeerTeclado7:
;teclado.c,54 :: 		for(c = 0; c < 4; c++)
	INCF        R5, 1 
;teclado.c,61 :: 		}
	GOTO        L_LeerTeclado4
L_LeerTeclado5:
;teclado.c,43 :: 		for(f = 0; f < 4; f++)
	INCF        R4, 1 
;teclado.c,62 :: 		}
	GOTO        L_LeerTeclado0
L_LeerTeclado1:
;teclado.c,64 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado.c,65 :: 		return 0;
	CLRF        R0 
;teclado.c,66 :: 		}
L_end_LeerTeclado:
	RETURN      0
; end of _LeerTeclado

_main:

;teclado.c,73 :: 		void main()
;teclado.c,79 :: 		ADCON0 = 0x00;
	CLRF        ADCON0+0 
;teclado.c,80 :: 		ADCON1 = 0x0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;teclado.c,81 :: 		CMCON = 0x07;
	MOVLW       7
	MOVWF       CMCON+0 
;teclado.c,84 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;teclado.c,85 :: 		LATD = 0x00;
	CLRF        LATD+0 
;teclado.c,88 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado.c,89 :: 		LATB = 0x00;
	CLRF        LATB+0 
;teclado.c,91 :: 		Delay_ms(500);
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main8:
	DECFSZ      R13, 1, 1
	BRA         L_main8
	DECFSZ      R12, 1, 1
	BRA         L_main8
	DECFSZ      R11, 1, 1
	BRA         L_main8
	NOP
	NOP
;teclado.c,94 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;teclado.c,95 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;teclado.c,96 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;teclado.c,98 :: 		Lcd_Out(1,1,"Practica 1 LCD");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_teclado+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_teclado+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;teclado.c,99 :: 		Lcd_Out(2,1,"Tecla:");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_teclado+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_teclado+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;teclado.c,101 :: 		while(1)
L_main9:
;teclado.c,104 :: 		tecla = LeerTeclado();
	CALL        _LeerTeclado+0, 0
	MOVF        R0, 0 
	MOVWF       main_tecla_L0+0 
;teclado.c,107 :: 		if(tecla != 0)
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_main11
;teclado.c,109 :: 		ByteToStr(tecla, txt);
	MOVF        main_tecla_L0+0, 0 
	MOVWF       FARG_ByteToStr_input+0 
	MOVLW       main_txt_L0+0
	MOVWF       FARG_ByteToStr_output+0 
	MOVLW       hi_addr(main_txt_L0+0)
	MOVWF       FARG_ByteToStr_output+1 
	CALL        _ByteToStr+0, 0
;teclado.c,111 :: 		Lcd_Out(2,9,"   ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       9
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_teclado+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_teclado+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;teclado.c,112 :: 		Lcd_Out(2,9,txt);
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       9
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       main_txt_L0+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(main_txt_L0+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;teclado.c,113 :: 		}
L_main11:
;teclado.c,115 :: 		Delay_ms(50);
	MOVLW       130
	MOVWF       R12, 0
	MOVLW       221
	MOVWF       R13, 0
L_main12:
	DECFSZ      R13, 1, 1
	BRA         L_main12
	DECFSZ      R12, 1, 1
	BRA         L_main12
	NOP
	NOP
;teclado.c,116 :: 		}
	GOTO        L_main9
;teclado.c,117 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
