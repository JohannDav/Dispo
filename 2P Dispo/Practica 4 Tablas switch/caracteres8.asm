
_main:

;caracteres8.c,2 :: 		void main()
;caracteres8.c,5 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;caracteres8.c,6 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;caracteres8.c,7 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;caracteres8.c,10 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;caracteres8.c,11 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;caracteres8.c,13 :: 		while(1)
L_main0:
;caracteres8.c,16 :: 		switch(PORTA)
	GOTO        L_main2
;caracteres8.c,18 :: 		case 0:
L_main4:
;caracteres8.c,19 :: 		PORTB = 0X76; //H
	MOVLW       118
	MOVWF       PORTB+0 
;caracteres8.c,20 :: 		break;
	GOTO        L_main3
;caracteres8.c,22 :: 		case 1:
L_main5:
;caracteres8.c,23 :: 		PORTB = 0X5C;//O
	MOVLW       92
	MOVWF       PORTB+0 
;caracteres8.c,24 :: 		break;
	GOTO        L_main3
;caracteres8.c,26 :: 		case 2:
L_main6:
;caracteres8.c,27 :: 		PORTB = 0X38;//L
	MOVLW       56
	MOVWF       PORTB+0 
;caracteres8.c,28 :: 		break;
	GOTO        L_main3
;caracteres8.c,29 :: 		case 3:
L_main7:
;caracteres8.c,30 :: 		PORTB = 0X77; //A
	MOVLW       119
	MOVWF       PORTB+0 
;caracteres8.c,31 :: 		break;
	GOTO        L_main3
;caracteres8.c,33 :: 		case 4:
L_main8:
;caracteres8.c,34 :: 		PORTB = 0X40; //-
	MOVLW       64
	MOVWF       PORTB+0 
;caracteres8.c,35 :: 		break;
	GOTO        L_main3
;caracteres8.c,36 :: 		case 5:
L_main9:
;caracteres8.c,37 :: 		PORTB = 0X30; // I
	MOVLW       48
	MOVWF       PORTB+0 
;caracteres8.c,38 :: 		break;
	GOTO        L_main3
;caracteres8.c,40 :: 		case 6:
L_main10:
;caracteres8.c,41 :: 		PORTB = 0X73; //P
	MOVLW       115
	MOVWF       PORTB+0 
;caracteres8.c,42 :: 		break;
	GOTO        L_main3
;caracteres8.c,44 :: 		case 7:
L_main11:
;caracteres8.c,45 :: 		PORTB = 0X54; //n
	MOVLW       84
	MOVWF       PORTB+0 
;caracteres8.c,46 :: 		break;
	GOTO        L_main3
;caracteres8.c,48 :: 		default:
L_main12:
;caracteres8.c,49 :: 		PORTB = 0X00;
	CLRF        PORTB+0 
;caracteres8.c,50 :: 		break;
	GOTO        L_main3
;caracteres8.c,52 :: 		}
L_main2:
	MOVF        PORTA+0, 0 
	XORLW       0
	BTFSC       STATUS+0, 2 
	GOTO        L_main4
	MOVF        PORTA+0, 0 
	XORLW       1
	BTFSC       STATUS+0, 2 
	GOTO        L_main5
	MOVF        PORTA+0, 0 
	XORLW       2
	BTFSC       STATUS+0, 2 
	GOTO        L_main6
	MOVF        PORTA+0, 0 
	XORLW       3
	BTFSC       STATUS+0, 2 
	GOTO        L_main7
	MOVF        PORTA+0, 0 
	XORLW       4
	BTFSC       STATUS+0, 2 
	GOTO        L_main8
	MOVF        PORTA+0, 0 
	XORLW       5
	BTFSC       STATUS+0, 2 
	GOTO        L_main9
	MOVF        PORTA+0, 0 
	XORLW       6
	BTFSC       STATUS+0, 2 
	GOTO        L_main10
	MOVF        PORTA+0, 0 
	XORLW       7
	BTFSC       STATUS+0, 2 
	GOTO        L_main11
	GOTO        L_main12
L_main3:
;caracteres8.c,53 :: 		}
	GOTO        L_main0
;caracteres8.c,54 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
