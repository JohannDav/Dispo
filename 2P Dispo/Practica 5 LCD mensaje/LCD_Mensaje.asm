
_main:

;LCD_Mensaje.c,37 :: 		void main(void)
;LCD_Mensaje.c,40 :: 		ADCON0 = 0x00;
	CLRF        ADCON0+0 
;LCD_Mensaje.c,41 :: 		ADCON1 = 0x0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;LCD_Mensaje.c,42 :: 		CMCON = 0x07;
	MOVLW       7
	MOVWF       CMCON+0 
;LCD_Mensaje.c,43 :: 		OSCCON = 0xFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;LCD_Mensaje.c,46 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;LCD_Mensaje.c,47 :: 		LATD = 0x00;
	CLRF        LATD+0 
;LCD_Mensaje.c,50 :: 		Delay_ms(50);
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
;LCD_Mensaje.c,51 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;LCD_Mensaje.c,53 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_Mensaje.c,54 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_Mensaje.c,57 :: 		Lcd_Out(1, 1, "Por favor Dios");
	MOVLW       1
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr1_LCD_Mensaje+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr1_LCD_Mensaje+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;LCD_Mensaje.c,58 :: 		Lcd_Out(2, 1, "AYUDAME");
	MOVLW       2
	MOVWF       FARG_Lcd_Out_row+0 
	MOVLW       1
	MOVWF       FARG_Lcd_Out_column+0 
	MOVLW       ?lstr2_LCD_Mensaje+0
	MOVWF       FARG_Lcd_Out_text+0 
	MOVLW       hi_addr(?lstr2_LCD_Mensaje+0)
	MOVWF       FARG_Lcd_Out_text+1 
	CALL        _Lcd_Out+0, 0
;LCD_Mensaje.c,61 :: 		while(1)
L_main1:
;LCD_Mensaje.c,63 :: 		}
	GOTO        L_main1
;LCD_Mensaje.c,64 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
