
_main:

;LCD_animacion.c,51 :: 		void main(void)
;LCD_animacion.c,56 :: 		ADCON0 = 0x00;
	CLRF        ADCON0+0 
;LCD_animacion.c,57 :: 		ADCON1 = 0x0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;LCD_animacion.c,58 :: 		CMCON = 0x07;
	MOVLW       7
	MOVWF       CMCON+0 
;LCD_animacion.c,59 :: 		OSCCON = 0xFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;LCD_animacion.c,62 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;LCD_animacion.c,63 :: 		LATD = 0x00;
	CLRF        LATD+0 
;LCD_animacion.c,66 :: 		Delay_ms(50);
	MOVLW       130
	MOVWF       R12, 0
	MOVLW       221
	MOVWF       R13, 0
L_main0:
	DECFSZ      R13, 1, 1
	BRA         L_main0
	DECFSZ      R12, 1, 1
	BRA         L_main0
	NOP
	NOP
;LCD_animacion.c,67 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;LCD_animacion.c,69 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_animacion.c,70 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_animacion.c,73 :: 		Lcd_Cmd(0x40);
	MOVLW       64
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_animacion.c,75 :: 		for(i = 0; i < 8; i++)
	CLRF        main_i_L0+0 
	CLRF        main_i_L0+1 
L_main1:
	MOVLW       128
	XORWF       main_i_L0+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main16
	MOVLW       8
	SUBWF       main_i_L0+0, 0 
L__main16:
	BTFSC       STATUS+0, 0 
	GOTO        L_main2
;LCD_animacion.c,77 :: 		Lcd_Chr_CP(caracter[i]);
	MOVLW       _caracter+0
	ADDWF       main_i_L0+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(_caracter+0)
	ADDWFC      main_i_L0+1, 0 
	MOVWF       TBLPTR+1 
	MOVLW       higher_addr(_caracter+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	BTFSC       main_i_L0+1, 7 
	MOVLW       255
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, FARG_Lcd_Chr_CP_out_char+0
	CALL        _Lcd_Chr_CP+0, 0
;LCD_animacion.c,75 :: 		for(i = 0; i < 8; i++)
	INFSNZ      main_i_L0+0, 1 
	INCF        main_i_L0+1, 1 
;LCD_animacion.c,78 :: 		}
	GOTO        L_main1
L_main2:
;LCD_animacion.c,84 :: 		while(1)
L_main4:
;LCD_animacion.c,89 :: 		for(i = 1; i <= 16; i++)
	MOVLW       1
	MOVWF       main_i_L0+0 
	MOVLW       0
	MOVWF       main_i_L0+1 
L_main6:
	MOVLW       128
	MOVWF       R0 
	MOVLW       128
	XORWF       main_i_L0+1, 0 
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main17
	MOVF        main_i_L0+0, 0 
	SUBLW       16
L__main17:
	BTFSS       STATUS+0, 0 
	GOTO        L_main7
;LCD_animacion.c,91 :: 		Lcd_Chr(1, i, 0);
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	CLRF        FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_animacion.c,93 :: 		Delay_ms(500);  // PAUSA ENTRE CADA POSICION DEL RECORRIDO
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main9:
	DECFSZ      R13, 1, 1
	BRA         L_main9
	DECFSZ      R12, 1, 1
	BRA         L_main9
	DECFSZ      R11, 1, 1
	BRA         L_main9
	NOP
	NOP
;LCD_animacion.c,95 :: 		Lcd_Chr(1, i, ' ');
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       32
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_animacion.c,89 :: 		for(i = 1; i <= 16; i++)
	INFSNZ      main_i_L0+0, 1 
	INCF        main_i_L0+1, 1 
;LCD_animacion.c,96 :: 		}
	GOTO        L_main6
L_main7:
;LCD_animacion.c,101 :: 		for(i = 16; i >= 1; i--)
	MOVLW       16
	MOVWF       main_i_L0+0 
	MOVLW       0
	MOVWF       main_i_L0+1 
L_main10:
	MOVLW       128
	XORWF       main_i_L0+1, 0 
	MOVWF       R0 
	MOVLW       128
	SUBWF       R0, 0 
	BTFSS       STATUS+0, 2 
	GOTO        L__main18
	MOVLW       1
	SUBWF       main_i_L0+0, 0 
L__main18:
	BTFSS       STATUS+0, 0 
	GOTO        L_main11
;LCD_animacion.c,103 :: 		Lcd_Chr(2, i, 0);
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	CLRF        FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_animacion.c,105 :: 		Delay_ms(500);  // PAUSA ENTRE CADA POSICION DEL RECORRIDO
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main13:
	DECFSZ      R13, 1, 1
	BRA         L_main13
	DECFSZ      R12, 1, 1
	BRA         L_main13
	DECFSZ      R11, 1, 1
	BRA         L_main13
	NOP
	NOP
;LCD_animacion.c,107 :: 		Lcd_Chr(2, i, ' ');
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       32
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_animacion.c,101 :: 		for(i = 16; i >= 1; i--)
	MOVLW       1
	SUBWF       main_i_L0+0, 1 
	MOVLW       0
	SUBWFB      main_i_L0+1, 1 
;LCD_animacion.c,108 :: 		}
	GOTO        L_main10
L_main11:
;LCD_animacion.c,110 :: 		Delay_ms(500);  // PAUSA ANTES DE VOLVER A INICIAR LA ANIMACION
	MOVLW       6
	MOVWF       R11, 0
	MOVLW       19
	MOVWF       R12, 0
	MOVLW       173
	MOVWF       R13, 0
L_main14:
	DECFSZ      R13, 1, 1
	BRA         L_main14
	DECFSZ      R12, 1, 1
	BRA         L_main14
	DECFSZ      R11, 1, 1
	BRA         L_main14
	NOP
	NOP
;LCD_animacion.c,111 :: 		}
	GOTO        L_main4
;LCD_animacion.c,112 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
