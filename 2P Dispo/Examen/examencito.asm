
_LeerTeclado:

;examencito.c,44 :: 		unsigned short LeerTeclado()
;examencito.c,48 :: 		for(f = 0; f < 4; f++)
	CLRF        R4 
L_LeerTeclado0:
	MOVLW       4
	SUBWF       R4, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado1
;examencito.c,50 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;examencito.c,51 :: 		LATB = 0x00;
	CLRF        LATB+0 
;examencito.c,53 :: 		TRISB = 0xFF ^ (1 << f);
	MOVF        R4, 0 
	MOVWF       R1 
	MOVLW       1
	MOVWF       R0 
	MOVF        R1, 0 
L__LeerTeclado62:
	BZ          L__LeerTeclado63
	RLCF        R0, 1 
	BCF         R0, 0 
	ADDLW       255
	GOTO        L__LeerTeclado62
L__LeerTeclado63:
	MOVLW       255
	XORWF       R0, 0 
	MOVWF       TRISB+0 
;examencito.c,55 :: 		Delay_ms(2);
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
;examencito.c,57 :: 		for(c = 0; c < 4; c++)
	CLRF        R5 
L_LeerTeclado4:
	MOVLW       4
	SUBWF       R5, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_LeerTeclado5
;examencito.c,59 :: 		if((PORTB & (0x10 << c)) == 0)
	MOVF        R5, 0 
	MOVWF       R2 
	MOVLW       16
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVF        R2, 0 
L__LeerTeclado64:
	BZ          L__LeerTeclado65
	RLCF        R0, 1 
	BCF         R0, 0 
	RLCF        R1, 1 
	ADDLW       255
	GOTO        L__LeerTeclado64
L__LeerTeclado65:
	MOVF        R0, 0 
	ANDWF       PORTB+0, 0 
	MOVWF       R2 
	MOVLW       0
	ANDWF       R1, 0 
	MOVWF       R3 
	MOVLW       0
	XORWF       R3, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__LeerTeclado66
	MOVLW       0
	XORWF       R2, 0 
L__LeerTeclado66:
	BTFSS       STATUS+0, 2 
	GOTO        L_LeerTeclado7
;examencito.c,61 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;examencito.c,62 :: 		return f * 4 + c + 1;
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
;examencito.c,63 :: 		}
L_LeerTeclado7:
;examencito.c,57 :: 		for(c = 0; c < 4; c++)
	INCF        R5, 1 
;examencito.c,64 :: 		}
	GOTO        L_LeerTeclado4
L_LeerTeclado5:
;examencito.c,48 :: 		for(f = 0; f < 4; f++)
	INCF        R4, 1 
;examencito.c,65 :: 		}
	GOTO        L_LeerTeclado0
L_LeerTeclado1:
;examencito.c,67 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;examencito.c,68 :: 		return 0;
	CLRF        R0 
;examencito.c,69 :: 		}
L_end_LeerTeclado:
	RETURN      0
; end of _LeerTeclado

_EsperarLiberacion:

;examencito.c,74 :: 		void EsperarLiberacion()
;examencito.c,76 :: 		while(LeerTeclado() != 0)
L_EsperarLiberacion8:
	CALL        _LeerTeclado+0, 0
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_EsperarLiberacion9
;examencito.c,78 :: 		Delay_ms(20);
	MOVLW       52
	MOVWF       R12, 0
	MOVLW       241
	MOVWF       R13, 0
L_EsperarLiberacion10:
	DECFSZ      R13, 1, 1
	BRA         L_EsperarLiberacion10
	DECFSZ      R12, 1, 1
	BRA         L_EsperarLiberacion10
	NOP
	NOP
;examencito.c,79 :: 		}
	GOTO        L_EsperarLiberacion8
L_EsperarLiberacion9:
;examencito.c,80 :: 		}
L_end_EsperarLiberacion:
	RETURN      0
; end of _EsperarLiberacion

_EsperarIntervalo:

;examencito.c,85 :: 		unsigned short EsperarIntervalo(unsigned short ciclos)
;examencito.c,90 :: 		for(i = 0; i < ciclos; i++)
	CLRF        EsperarIntervalo_i_L0+0 
L_EsperarIntervalo11:
	MOVF        FARG_EsperarIntervalo_ciclos+0, 0 
	SUBWF       EsperarIntervalo_i_L0+0, 0 
	BTFSC       STATUS+0, 0 
	GOTO        L_EsperarIntervalo12
;examencito.c,92 :: 		tecla = LeerTeclado();
	CALL        _LeerTeclado+0, 0
;examencito.c,94 :: 		if(tecla != 0)
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_EsperarIntervalo14
;examencito.c,96 :: 		EsperarLiberacion();
	CALL        _EsperarLiberacion+0, 0
;examencito.c,97 :: 		return 0;
	CLRF        R0 
	GOTO        L_end_EsperarIntervalo
;examencito.c,98 :: 		}
L_EsperarIntervalo14:
;examencito.c,100 :: 		Delay_ms(10);
	MOVLW       26
	MOVWF       R12, 0
	MOVLW       248
	MOVWF       R13, 0
L_EsperarIntervalo15:
	DECFSZ      R13, 1, 1
	BRA         L_EsperarIntervalo15
	DECFSZ      R12, 1, 1
	BRA         L_EsperarIntervalo15
	NOP
;examencito.c,90 :: 		for(i = 0; i < ciclos; i++)
	INCF        EsperarIntervalo_i_L0+0, 1 
;examencito.c,101 :: 		}
	GOTO        L_EsperarIntervalo11
L_EsperarIntervalo12:
;examencito.c,103 :: 		return 1;
	MOVLW       1
	MOVWF       R0 
;examencito.c,104 :: 		}
L_end_EsperarIntervalo:
	RETURN      0
; end of _EsperarIntervalo

_main:

;examencito.c,109 :: 		void main()
;examencito.c,121 :: 		OSCCON = 0xFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;examencito.c,123 :: 		ADCON0 = 0x00;
	CLRF        ADCON0+0 
;examencito.c,124 :: 		ADCON1 = 0x0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;examencito.c,125 :: 		CMCON = 0x07;
	MOVLW       7
	MOVWF       CMCON+0 
;examencito.c,129 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;examencito.c,130 :: 		LATD = 0x00;
	CLRF        LATD+0 
;examencito.c,134 :: 		TRISB = 0xFF;
	MOVLW       255
	MOVWF       TRISB+0 
;examencito.c,135 :: 		LATB = 0x00;
	CLRF        LATB+0 
;examencito.c,137 :: 		INTCON2.RBPU = 0;
	BCF         INTCON2+0, 7 
;examencito.c,141 :: 		TRISA3_bit = 0;
	BCF         TRISA3_bit+0, BitPos(TRISA3_bit+0) 
;examencito.c,142 :: 		LATA3_bit = 0;
	BCF         LATA3_bit+0, BitPos(LATA3_bit+0) 
;examencito.c,144 :: 		Delay_ms(500);
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main16:
	DECFSZ      R13, 1, 1
	BRA         L_main16
	DECFSZ      R12, 1, 1
	BRA         L_main16
	DECFSZ      R11, 1, 1
	BRA         L_main16
	NOP
	NOP
;examencito.c,148 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;examencito.c,149 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;examencito.c,150 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;examencito.c,155 :: 		while(1)
L_main17:
;examencito.c,157 :: 		LATA3_bit = 0;
	BCF         LATA3_bit+0, BitPos(LATA3_bit+0) 
;examencito.c,159 :: 		duracion = 0;
	CLRF        main_duracion_L0+0 
;examencito.c,160 :: 		falla = 0;
	CLRF        main_falla_L0+0 
;examencito.c,161 :: 		iniciar = 0;
	CLRF        main_iniciar_L0+0 
;examencito.c,165 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;examencito.c,167 :: 		Lcd_Out(1,1,"BIENVENIDO");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,168 :: 		Lcd_Out(2,1,"Tiempo: --");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,173 :: 		while(iniciar == 0 && falla == 0)
L_main19:
	MOVF        main_iniciar_L0+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main20
	MOVF        main_falla_L0+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main20
L__main60:
;examencito.c,175 :: 		tecla = LeerTeclado();
	CALL        _LeerTeclado+0, 0
	MOVF        R0, 0 
	MOVWF       main_tecla_L0+0 
;examencito.c,177 :: 		if(tecla != 0)
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_main23
;examencito.c,179 :: 		letra = mapa_teclado[tecla];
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
;examencito.c,181 :: 		EsperarLiberacion();
	CALL        _EsperarLiberacion+0, 0
;examencito.c,183 :: 		if(letra == '1')
	MOVF        main_letra_L0+0, 0 
	XORLW       49
	BTFSS       STATUS+0, 2 
	GOTO        L_main24
;examencito.c,185 :: 		duracion = 3;
	MOVLW       3
	MOVWF       main_duracion_L0+0 
;examencito.c,186 :: 		Lcd_Out(2,1,"Tiempo: 30 min ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr3_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr3_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,187 :: 		}
	GOTO        L_main25
L_main24:
;examencito.c,188 :: 		else if(letra == '2')
	MOVF        main_letra_L0+0, 0 
	XORLW       50
	BTFSS       STATUS+0, 2 
	GOTO        L_main26
;examencito.c,190 :: 		duracion = 6;
	MOVLW       6
	MOVWF       main_duracion_L0+0 
;examencito.c,191 :: 		Lcd_Out(2,1,"Tiempo: 1 hora ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr4_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr4_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,192 :: 		}
	GOTO        L_main27
L_main26:
;examencito.c,193 :: 		else if(letra == '3')
	MOVF        main_letra_L0+0, 0 
	XORLW       51
	BTFSS       STATUS+0, 2 
	GOTO        L_main28
;examencito.c,195 :: 		duracion = 9;
	MOVLW       9
	MOVWF       main_duracion_L0+0 
;examencito.c,196 :: 		Lcd_Out(2,1,"Tiempo: 90 min ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr5_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr5_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,197 :: 		}
	GOTO        L_main29
L_main28:
;examencito.c,198 :: 		else if(letra == '4')
	MOVF        main_letra_L0+0, 0 
	XORLW       52
	BTFSS       STATUS+0, 2 
	GOTO        L_main30
;examencito.c,200 :: 		duracion = 12;
	MOVLW       12
	MOVWF       main_duracion_L0+0 
;examencito.c,201 :: 		Lcd_Out(2,1,"Tiempo: 2 horas");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr6_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr6_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,202 :: 		}
	GOTO        L_main31
L_main30:
;examencito.c,203 :: 		else if(letra == '*' && duracion != 0)
	MOVF        main_letra_L0+0, 0 
	XORLW       42
	BTFSS       STATUS+0, 2 
	GOTO        L_main34
	MOVF        main_duracion_L0+0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_main34
L__main59:
;examencito.c,205 :: 		iniciar = 1;
	MOVLW       1
	MOVWF       main_iniciar_L0+0 
;examencito.c,206 :: 		}
	GOTO        L_main35
L_main34:
;examencito.c,209 :: 		falla = 1;
	MOVLW       1
	MOVWF       main_falla_L0+0 
;examencito.c,210 :: 		}
L_main35:
L_main31:
L_main29:
L_main27:
L_main25:
;examencito.c,211 :: 		}
L_main23:
;examencito.c,213 :: 		Delay_ms(20);
	MOVLW       52
	MOVWF       R12, 0
	MOVLW       241
	MOVWF       R13, 0
L_main36:
	DECFSZ      R13, 1, 1
	BRA         L_main36
	DECFSZ      R12, 1, 1
	BRA         L_main36
	NOP
	NOP
;examencito.c,214 :: 		}
	GOTO        L_main19
L_main20:
;examencito.c,219 :: 		if(falla == 0 && iniciar == 1)
	MOVF        main_falla_L0+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main39
	MOVF        main_iniciar_L0+0, 0 
	XORLW       1
	BTFSS       STATUS+0, 2 
	GOTO        L_main39
L__main58:
;examencito.c,221 :: 		if(EsperarIntervalo(50) == 0)
	MOVLW       50
	MOVWF       FARG_EsperarIntervalo_ciclos+0 
	CALL        _EsperarIntervalo+0, 0
	MOVF        R0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main40
;examencito.c,223 :: 		falla = 1;
	MOVLW       1
	MOVWF       main_falla_L0+0 
;examencito.c,224 :: 		}
L_main40:
;examencito.c,225 :: 		}
L_main39:
;examencito.c,230 :: 		if(falla == 0 && iniciar == 1)
	MOVF        main_falla_L0+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main43
	MOVF        main_iniciar_L0+0, 0 
	XORLW       1
	BTFSS       STATUS+0, 2 
	GOTO        L_main43
L__main57:
;examencito.c,232 :: 		LATA3_bit = 1;
	BSF         LATA3_bit+0, BitPos(LATA3_bit+0) 
;examencito.c,234 :: 		restante = duracion;
	MOVF        main_duracion_L0+0, 0 
	MOVWF       main_restante_L0+0 
;examencito.c,238 :: 		while(restante > 0 && falla == 0)
L_main44:
	MOVF        main_restante_L0+0, 0 
	SUBLW       0
	BTFSC       STATUS+0, 0 
	GOTO        L_main45
	MOVF        main_falla_L0+0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main45
L__main56:
;examencito.c,240 :: 		Lcd_Out(1,1,"VENTILADOR ON  ");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr7_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr7_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,242 :: 		Lcd_Out(2,1,"Restan: ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr8_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr8_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,244 :: 		Lcd_Chr(2,9,(restante / 10) + '0');
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       9
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       10
	MOVWF       R4 
	MOVF        main_restante_L0+0, 0 
	MOVWF       R0 
	CALL        _Div_8X8_U+0, 0
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;examencito.c,245 :: 		Lcd_Chr(2,10,(restante % 10) + '0');
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVLW       10
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       10
	MOVWF       R4 
	MOVF        main_restante_L0+0, 0 
	MOVWF       R0 
	CALL        _Div_8X8_U+0, 0
	MOVF        R8, 0 
	MOVWF       R0 
	MOVLW       48
	ADDWF       R0, 0 
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;examencito.c,247 :: 		Lcd_Out(2,11," s   ");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       11
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr9_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr9_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,249 :: 		if(EsperarIntervalo(100) == 0)
	MOVLW       100
	MOVWF       FARG_EsperarIntervalo_ciclos+0 
	CALL        _EsperarIntervalo+0, 0
	MOVF        R0, 0 
	XORLW       0
	BTFSS       STATUS+0, 2 
	GOTO        L_main48
;examencito.c,251 :: 		falla = 1;
	MOVLW       1
	MOVWF       main_falla_L0+0 
;examencito.c,252 :: 		}
	GOTO        L_main49
L_main48:
;examencito.c,255 :: 		restante--;
	DECF        main_restante_L0+0, 1 
;examencito.c,256 :: 		}
L_main49:
;examencito.c,257 :: 		}
	GOTO        L_main44
L_main45:
;examencito.c,258 :: 		}
L_main43:
;examencito.c,263 :: 		LATA3_bit = 0;
	BCF         LATA3_bit+0, BitPos(LATA3_bit+0) 
;examencito.c,268 :: 		if(falla == 1)
	MOVF        main_falla_L0+0, 0 
	XORLW       1
	BTFSS       STATUS+0, 2 
	GOTO        L_main50
;examencito.c,270 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;examencito.c,272 :: 		Lcd_Out(1,1,"REVISAR SISTEMA");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr10_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr10_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,273 :: 		Lcd_Out(2,1,"Presione A");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr11_examencito+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr11_examencito+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;examencito.c,275 :: 		while(1)
L_main51:
;examencito.c,277 :: 		tecla = LeerTeclado();
	CALL        _LeerTeclado+0, 0
	MOVF        R0, 0 
	MOVWF       main_tecla_L0+0 
;examencito.c,279 :: 		if(tecla != 0)
	MOVF        R0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_main53
;examencito.c,281 :: 		letra = mapa_teclado[tecla];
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
;examencito.c,283 :: 		EsperarLiberacion();
	CALL        _EsperarLiberacion+0, 0
;examencito.c,285 :: 		if(letra == 'A')
	MOVF        main_letra_L0+0, 0 
	XORLW       65
	BTFSS       STATUS+0, 2 
	GOTO        L_main54
;examencito.c,287 :: 		break;
	GOTO        L_main52
;examencito.c,288 :: 		}
L_main54:
;examencito.c,289 :: 		}
L_main53:
;examencito.c,291 :: 		Delay_ms(20);
	MOVLW       52
	MOVWF       R12, 0
	MOVLW       241
	MOVWF       R13, 0
L_main55:
	DECFSZ      R13, 1, 1
	BRA         L_main55
	DECFSZ      R12, 1, 1
	BRA         L_main55
	NOP
	NOP
;examencito.c,292 :: 		}
	GOTO        L_main51
L_main52:
;examencito.c,293 :: 		}
L_main50:
;examencito.c,298 :: 		}
	GOTO        L_main17
;examencito.c,299 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
