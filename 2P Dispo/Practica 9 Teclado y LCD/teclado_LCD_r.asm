
_LeerTeclado:

;teclado_LCD_r.c,47 :: 		unsigned short LeerTeclado()
;teclado_LCD_r.c,51 :: 		for(f = 0; f < 4; f++)
	CLRF        R4 
L_LeerTeclado0:
	MOVLW       4
	SUBWF       R4, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado1
;teclado_LCD_r.c,53 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado_LCD_r.c,54 :: 		LATB = 0x00;
	CLRF        LATB+0 
;teclado_LCD_r.c,56 :: 		TRISB = 0xFF ^ (1 << f);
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
;teclado_LCD_r.c,58 :: 		Delay_ms(2);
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
;teclado_LCD_r.c,60 :: 		for(c = 0; c < 4; c++)
	CLRF        R5 
L_LeerTeclado4:
	MOVLW       4
	SUBWF       R5, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado5
;teclado_LCD_r.c,62 :: 		if((PORTB & (0x10 << c)) == 0)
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
;teclado_LCD_r.c,64 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado_LCD_r.c,65 :: 		return f * 4 + c + 1;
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
;teclado_LCD_r.c,66 :: 		}
L_LeerTeclado7:
;teclado_LCD_r.c,60 :: 		for(c = 0; c < 4; c++)
	INCF        R5, 1 
;teclado_LCD_r.c,67 :: 		}
	GOTO        L_LeerTeclado4
L_LeerTeclado5:
;teclado_LCD_r.c,51 :: 		for(f = 0; f < 4; f++)
	INCF        R4, 1 
;teclado_LCD_r.c,68 :: 		}
	GOTO        L_LeerTeclado0
L_LeerTeclado1:
;teclado_LCD_r.c,70 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado_LCD_r.c,71 :: 		return 0;
	CLRF        R0 
;teclado_LCD_r.c,72 :: 		}
L_end_LeerTeclado:
	RETURN      0
; end of _LeerTeclado

_main:

;teclado_LCD_r.c,79 :: 		void main()
;teclado_LCD_r.c,85 :: 		ADCON0 = 0x00;
	CLRF        ADCON0+0 
;teclado_LCD_r.c,86 :: 		ADCON1 = 0x0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;teclado_LCD_r.c,87 :: 		CMCON = 0x07;
	MOVLW       7
	MOVWF       CMCON+0 
;teclado_LCD_r.c,90 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;teclado_LCD_r.c,91 :: 		LATD = 0x00;
	CLRF        LATD+0 
;teclado_LCD_r.c,94 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;teclado_LCD_r.c,95 :: 		LATB = 0x00;
	CLRF        LATB+0 
;teclado_LCD_r.c,98 :: 		INTCON2.RBPU = 0;
	BCF         INTCON2+0, 7 
;teclado_LCD_r.c,100 :: 		Delay_ms(500);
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
;teclado_LCD_r.c,103 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;teclado_LCD_r.c,104 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;teclado_LCD_r.c,105 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;teclado_LCD_r.c,107 :: 		Lcd_Out(1,1,"USO DEL TECLADO");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_teclado_LCD_r+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_teclado_LCD_r+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;teclado_LCD_r.c,108 :: 		Lcd_Out(2,1,"Tecla:");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_teclado_LCD_r+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_teclado_LCD_r+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;teclado_LCD_r.c,110 :: 		while(1)
L_main9:
;teclado_LCD_r.c,113 :: 		tecla = LeerTeclado();
	CALL        _LeerTeclado+0, 0
	MOVF        R0, 0 
	MOVWF       main_tecla_L0+0 
;teclado_LCD_r.c,116 :: 		if(tecla != 0)
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_main11
;teclado_LCD_r.c,118 :: 		letra = mapa_teclado[tecla];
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
;teclado_LCD_r.c,120 :: 		Lcd_Out(2,8,"   ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       8
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_teclado_LCD_r+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_teclado_LCD_r+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;teclado_LCD_r.c,121 :: 		Lcd_Chr(2,8,letra);
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       8
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVF        main_letra_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;teclado_LCD_r.c,122 :: 		}
L_main11:
;teclado_LCD_r.c,124 :: 		Delay_ms(50);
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
;teclado_LCD_r.c,125 :: 		}
	GOTO        L_main9
;teclado_LCD_r.c,126 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
