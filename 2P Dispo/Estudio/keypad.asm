
_LeerTeclado:

;keypad.c,39 :: 		unsigned short LeerTeclado()
;keypad.c,43 :: 		for(f = 0; f < 4; f++)
	CLRF        R4 
L_LeerTeclado0:
	MOVLW       4
	SUBWF       R4, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado1
;keypad.c,45 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;keypad.c,46 :: 		LATB = 0x00;
	CLRF        LATB+0 
;keypad.c,48 :: 		TRISB = 0xFF ^ (1 << f);
	MOVF        R4, 0 
	MOVWF       R1 
	MOVLW       1
	MOVWF       R0 
	MOVF        R1, 0 
L__LeerTeclado18:
	BZ          L__LeerTeclado19
	RLCF        R0, 1 
	BCF         R0, 0 
	ADDLW       255
	GOTO        L__LeerTeclado18
L__LeerTeclado19:
	MOVLW       255
	XORWF       R0, 0 
	MOVWF       TRISB+0 
;keypad.c,50 :: 		Delay_ms(2);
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
;keypad.c,52 :: 		for(c = 0; c < 4; c++)
	CLRF        R5 
L_LeerTeclado4:
	MOVLW       4
	SUBWF       R5, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado5
;keypad.c,54 :: 		if((PORTB & (0x10 << c)) == 0)
	MOVF        R5, 0 
	MOVWF       R2 
	MOVLW       16
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__LeerTeclado20:
	BZ          L__LeerTeclado21
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__LeerTeclado20
L__LeerTeclado21:
	MOVF        R0, 0 
	ANDWF       PORTB+0, 0 
	MOVWF       R2 
	MOVLW       0
	ANDWF       R1, 0 
	MOVWF       R3 
	MOVLW       0
	XORWF       R3, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__LeerTeclado22
	MOVLW       0
	XORWF       R2, 0 
L__LeerTeclado22:
	BTFSS       STATUS+0, 2 
	GOTO        L_LeerTeclado7
;keypad.c,56 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;keypad.c,57 :: 		return f * 4 + c + 1;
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
;keypad.c,58 :: 		}
L_LeerTeclado7:
;keypad.c,52 :: 		for(c = 0; c < 4; c++)
	INCF        R5, 1 
;keypad.c,59 :: 		}
	GOTO        L_LeerTeclado4
L_LeerTeclado5:
;keypad.c,43 :: 		for(f = 0; f < 4; f++)
	INCF        R4, 1 
;keypad.c,60 :: 		}
	GOTO        L_LeerTeclado0
L_LeerTeclado1:
;keypad.c,62 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;keypad.c,63 :: 		return 0;
	CLRF        R0 
;keypad.c,64 :: 		}
L_end_LeerTeclado:
	RETURN      0
; end of _LeerTeclado

_main:

;keypad.c,69 :: 		void main()
;keypad.c,76 :: 		OSCCON = 0xFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;keypad.c,77 :: 		ADCON0 = 0x00;
	CLRF        ADCON0+0 
;keypad.c,78 :: 		ADCON1 = 0x0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;keypad.c,79 :: 		CMCON = 0x07;
	MOVLW       7
	MOVWF       CMCON+0 
;keypad.c,81 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;keypad.c,82 :: 		LATD = 0x00;
	CLRF        LATD+0 
;keypad.c,84 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;keypad.c,85 :: 		LATB = 0x00;
	CLRF        LATB+0 
;keypad.c,87 :: 		INTCON2.RBPU = 0;
	BCF         INTCON2+0, 7 
;keypad.c,89 :: 		Delay_ms(500);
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
;keypad.c,93 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;keypad.c,94 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;keypad.c,95 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;keypad.c,99 :: 		Lcd_Out(1,1,"MI PROGRAMA");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_keypad+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_keypad+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;keypad.c,100 :: 		Lcd_Out(2,1,"PRESIONE TECLA");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_keypad+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_keypad+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;keypad.c,104 :: 		while(1)
L_main9:
;keypad.c,106 :: 		tecla = LeerTeclado();
	CALL        _LeerTeclado+0, 0
	MOVF        R0, 0 
	MOVWF       main_tecla_L0+0 
;keypad.c,108 :: 		if(tecla != 0)
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_main11
;keypad.c,110 :: 		letra = mapa_teclado[tecla];
	MOVLW       _mapa_teclado+0
	MOVWF       FSR0L+0 
	MOVLW       hi_addr(_mapa_teclado+0)
	MOVWF       FSR0L+1 
	MOVF        main_tecla_L0+0, 0 
	ADDWF       FSR0L+0, 1 
	BTFSC       STATUS+0, 0 
	INCF        FSR0L+1, 1 
	MOVF        POSTINC0+0, 0 
	MOVWF       main_letra_L0+0 
;keypad.c,114 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;keypad.c,116 :: 		if(letra == '1')
	MOVF        main_letra_L0+0, 0 
	XORLW       49
	BTFSS       STATUS+0, 2 
	GOTO        L_main12
;keypad.c,118 :: 		Lcd_Out(1,1,"PRESIONASTE:");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_keypad+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_keypad+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;keypad.c,119 :: 		Lcd_Chr(2,1,letra);
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVF        main_letra_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;keypad.c,120 :: 		}
	GOTO        L_main13
L_main12:
;keypad.c,121 :: 		else if(letra == '2')
	MOVF        main_letra_L0+0, 0 
	XORLW       50
	BTFSS       STATUS+0, 2 
	GOTO        L_main14
;keypad.c,123 :: 		Lcd_Out(1,1,"PRESIONASTE:");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr4_keypad+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr4_keypad+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;keypad.c,124 :: 		Lcd_Chr(2,1,letra);
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVF        main_letra_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;keypad.c,125 :: 		}
	GOTO        L_main15
L_main14:
;keypad.c,128 :: 		Lcd_Out(1,1,"OTRA TECLA");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr5_keypad+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr5_keypad+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;keypad.c,129 :: 		Lcd_Chr(2,1,letra);
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVF        main_letra_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;keypad.c,130 :: 		}
L_main15:
L_main13:
;keypad.c,131 :: 		}
L_main11:
;keypad.c,133 :: 		Delay_ms(50);
	MOVLW       130
	MOVWF       R12, 0
	MOVLW       221
	MOVWF       R13, 0
L_main16:
	DECFSZ      R13, 1, 1
	BRA         L_main16
	DECFSZ      R12, 1, 1
	BRA         L_main16
	NOP
	NOP
;keypad.c,134 :: 		}
	GOTO        L_main9
;keypad.c,135 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
