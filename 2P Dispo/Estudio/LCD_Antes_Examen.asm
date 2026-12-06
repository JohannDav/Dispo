
_CustomChar:

;LCD_Antes_Examen.c,32 :: 		void CustomChar(char pos_row, char pos_char) {
;LCD_Antes_Examen.c,35 :: 		Lcd_Cmd(64);
	MOVLW       64
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_Antes_Examen.c,37 :: 		for(i = 0; i <= 7; i++)
	CLRF        CustomChar_i_L0+0 
L_CustomChar0:
	MOVF        CustomChar_i_L0+0, 0 
	SUBLW       7
	BTFSS       STATUS+0, 0 
	GOTO        L_CustomChar1
;LCD_Antes_Examen.c,38 :: 		Lcd_Chr_CP(character[i]);
	MOVLW       _character+0
	ADDWF       CustomChar_i_L0+0, 0 
	MOVWF       TBLPTR+0 
	MOVLW       hi_addr(_character+0)
	MOVWF       TBLPTR+1 
	MOVLW       0
	ADDWFC      TBLPTR+1, 1 
	MOVLW       higher_addr(_character+0)
	MOVWF       TBLPTR+2 
	MOVLW       0
	ADDWFC      TBLPTR+2, 1 
	TBLRD*+
	MOVFF       TABLAT+0, FARG_Lcd_Chr_CP_out_char+0
	CALL        _Lcd_Chr_CP+0, 0
;LCD_Antes_Examen.c,37 :: 		for(i = 0; i <= 7; i++)
	INCF        CustomChar_i_L0+0, 1 
;LCD_Antes_Examen.c,38 :: 		Lcd_Chr_CP(character[i]);
	GOTO        L_CustomChar0
L_CustomChar1:
;LCD_Antes_Examen.c,40 :: 		Lcd_Cmd(_LCD_RETURN_HOME);
	MOVLW       2
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_Antes_Examen.c,41 :: 		Lcd_Chr(pos_row, pos_char, 0);
	MOVF        FARG_CustomChar_pos_row+0, 0 
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        FARG_CustomChar_pos_char+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	CLRF        FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_Antes_Examen.c,42 :: 		}
L_end_CustomChar:
	RETURN      0
; end of _CustomChar

_main:

;LCD_Antes_Examen.c,47 :: 		void main() {
;LCD_Antes_Examen.c,50 :: 		OSCCON = 0xFF;
	MOVLW       255
	MOVWF       OSCCON+0 
;LCD_Antes_Examen.c,51 :: 		ADCON0 = 0x00;
	CLRF        ADCON0+0 
;LCD_Antes_Examen.c,52 :: 		ADCON1 = 0x0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;LCD_Antes_Examen.c,53 :: 		CMCON = 0x07;
	MOVLW       7
	MOVWF       CMCON+0 
;LCD_Antes_Examen.c,55 :: 		TRISD = 0x00;
	CLRF        TRISD+0 
;LCD_Antes_Examen.c,56 :: 		LATD = 0x00;
	CLRF        LATD+0 
;LCD_Antes_Examen.c,58 :: 		Delay_ms(50);
	MOVLW       130
	MOVWF       R12, 0
	MOVLW       221
	MOVWF       R13, 0
L_main3:
	DECFSZ      R13, 1, 1
	BRA         L_main3
	DECFSZ      R12, 1, 1
	BRA         L_main3
	NOP
	NOP
;LCD_Antes_Examen.c,59 :: 		Lcd_Init();
	CALL        _Lcd_Init+0, 0
;LCD_Antes_Examen.c,61 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW       1
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_Antes_Examen.c,62 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW       12
	MOVWF       FARG_Lcd_Cmd_out_char+0 
	CALL        _Lcd_Cmd+0, 0
;LCD_Antes_Examen.c,65 :: 		CustomChar(1,1);
	MOVLW       1
	MOVWF       FARG_CustomChar_pos_row+0 
	MOVLW       1
	MOVWF       FARG_CustomChar_pos_char+0 
	CALL        _CustomChar+0, 0
;LCD_Antes_Examen.c,67 :: 		while(1) {
L_main4:
;LCD_Antes_Examen.c,70 :: 		for(i = 1; i <= 16; i++) {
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
	GOTO        L__main16
	MOVF        main_i_L0+0, 0 
	SUBLW       16
L__main16:
	BTFSS       STATUS+0, 0 
	GOTO        L_main7
;LCD_Antes_Examen.c,71 :: 		Lcd_Chr(1,i,0);
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	CLRF        FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_Antes_Examen.c,72 :: 		Delay_ms(250);
	MOVLW       3
	MOVWF       R11, 0
	MOVLW       138
	MOVWF       R12, 0
	MOVLW       85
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
;LCD_Antes_Examen.c,73 :: 		Lcd_Chr(1,i,' ');
	MOVLW       1
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       32
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_Antes_Examen.c,70 :: 		for(i = 1; i <= 16; i++) {
	INFSNZ      main_i_L0+0, 1 
	INCF        main_i_L0+1, 1 
;LCD_Antes_Examen.c,74 :: 		}
	GOTO        L_main6
L_main7:
;LCD_Antes_Examen.c,77 :: 		for(i = 16; i >= 1; i--) {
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
	GOTO        L__main17
	MOVLW       1
	SUBWF       main_i_L0+0, 0 
L__main17:
	BTFSS       STATUS+0, 0 
	GOTO        L_main11
;LCD_Antes_Examen.c,78 :: 		Lcd_Chr(2,i,0);
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	CLRF        FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_Antes_Examen.c,79 :: 		Delay_ms(250);
	MOVLW       3
	MOVWF       R11, 0
	MOVLW       138
	MOVWF       R12, 0
	MOVLW       85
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
;LCD_Antes_Examen.c,80 :: 		Lcd_Chr(2,i,' ');
	MOVLW       2
	MOVWF       FARG_Lcd_Chr_row+0 
	MOVF        main_i_L0+0, 0 
	MOVWF       FARG_Lcd_Chr_column+0 
	MOVLW       32
	MOVWF       FARG_Lcd_Chr_out_char+0 
	CALL        _Lcd_Chr+0, 0
;LCD_Antes_Examen.c,77 :: 		for(i = 16; i >= 1; i--) {
	MOVLW       1
	SUBWF       main_i_L0+0, 1 
	MOVLW       0
	SUBWFB      main_i_L0+1, 1 
;LCD_Antes_Examen.c,81 :: 		}
	GOTO        L_main10
L_main11:
;LCD_Antes_Examen.c,83 :: 		}
	GOTO        L_main4
;LCD_Antes_Examen.c,84 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
