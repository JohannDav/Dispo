
_main:

;caracteres15.c,2 :: 		void main()
;caracteres15.c,5 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;caracteres15.c,6 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;caracteres15.c,7 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;caracteres15.c,10 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;caracteres15.c,11 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;caracteres15.c,13 :: 		while(1)
L_main0:
;caracteres15.c,15 :: 		switch(PORTA)
	GOTO        L_main2
;caracteres15.c,17 :: 		case 0:
L_main4:
;caracteres15.c,18 :: 		PORTB = 0X76; // H
	MOVLW       118
	MOVWF       PORTB+0 
;caracteres15.c,19 :: 		break;
	GOTO        L_main3
;caracteres15.c,21 :: 		case 1:
L_main5:
;caracteres15.c,22 :: 		PORTB = 0X5C; // O
	MOVLW       92
	MOVWF       PORTB+0 
;caracteres15.c,23 :: 		break;
	GOTO        L_main3
;caracteres15.c,25 :: 		case 2:
L_main6:
;caracteres15.c,26 :: 		PORTB = 0X54; // N
	MOVLW       84
	MOVWF       PORTB+0 
;caracteres15.c,27 :: 		break;
	GOTO        L_main3
;caracteres15.c,29 :: 		case 3:
L_main7:
;caracteres15.c,30 :: 		PORTB = 0X79; // E
	MOVLW       121
	MOVWF       PORTB+0 
;caracteres15.c,31 :: 		break;
	GOTO        L_main3
;caracteres15.c,33 :: 		case 4:
L_main8:
;caracteres15.c,34 :: 		PORTB = 0X66; // Y
	MOVLW       102
	MOVWF       PORTB+0 
;caracteres15.c,35 :: 		break;
	GOTO        L_main3
;caracteres15.c,37 :: 		case 5:
L_main9:
;caracteres15.c,38 :: 		PORTB = 0X58; // C
	MOVLW       88
	MOVWF       PORTB+0 
;caracteres15.c,39 :: 		break;
	GOTO        L_main3
;caracteres15.c,41 :: 		case 6:
L_main10:
;caracteres15.c,42 :: 		PORTB = 0X5C; // O
	MOVLW       92
	MOVWF       PORTB+0 
;caracteres15.c,43 :: 		break;
	GOTO        L_main3
;caracteres15.c,45 :: 		case 7:
L_main11:
;caracteres15.c,46 :: 		PORTB = 0X54; // N
	MOVLW       84
	MOVWF       PORTB+0 
;caracteres15.c,47 :: 		break;
	GOTO        L_main3
;caracteres15.c,49 :: 		case 8:
L_main12:
;caracteres15.c,50 :: 		PORTB = 0X3E; // U
	MOVLW       62
	MOVWF       PORTB+0 
;caracteres15.c,51 :: 		break;
	GOTO        L_main3
;caracteres15.c,53 :: 		case 9:
L_main13:
;caracteres15.c,54 :: 		PORTB = 0X73; // P
	MOVLW       115
	MOVWF       PORTB+0 
;caracteres15.c,55 :: 		break;
	GOTO        L_main3
;caracteres15.c,57 :: 		case 10:
L_main14:
;caracteres15.c,58 :: 		PORTB = 0X06; // I
	MOVLW       6
	MOVWF       PORTB+0 
;caracteres15.c,59 :: 		break;
	GOTO        L_main3
;caracteres15.c,61 :: 		case 11:
L_main15:
;caracteres15.c,62 :: 		PORTB = 0X06; // I
	MOVLW       6
	MOVWF       PORTB+0 
;caracteres15.c,63 :: 		break;
	GOTO        L_main3
;caracteres15.c,65 :: 		case 12:
L_main16:
;caracteres15.c,66 :: 		PORTB = 0X39; // C
	MOVLW       57
	MOVWF       PORTB+0 
;caracteres15.c,67 :: 		break;
	GOTO        L_main3
;caracteres15.c,69 :: 		case 13:
L_main17:
;caracteres15.c,70 :: 		PORTB = 0X6D; // S
	MOVLW       109
	MOVWF       PORTB+0 
;caracteres15.c,71 :: 		break;
	GOTO        L_main3
;caracteres15.c,73 :: 		case 14:
L_main18:
;caracteres15.c,74 :: 		PORTB = 0X77; // A
	MOVLW       119
	MOVWF       PORTB+0 
;caracteres15.c,75 :: 		break;
	GOTO        L_main3
;caracteres15.c,77 :: 		default:
L_main19:
;caracteres15.c,78 :: 		PORTB = 0X00;
	CLRF        PORTB+0 
;caracteres15.c,79 :: 		break;
	GOTO        L_main3
;caracteres15.c,80 :: 		}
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
	MOVF        PORTA+0, 0 
	XORLW       8
	BTFSC       STATUS+0, 2 
	GOTO        L_main12
	MOVF        PORTA+0, 0 
	XORLW       9
	BTFSC       STATUS+0, 2 
	GOTO        L_main13
	MOVF        PORTA+0, 0 
	XORLW       10
	BTFSC       STATUS+0, 2 
	GOTO        L_main14
	MOVF        PORTA+0, 0 
	XORLW       11
	BTFSC       STATUS+0, 2 
	GOTO        L_main15
	MOVF        PORTA+0, 0 
	XORLW       12
	BTFSC       STATUS+0, 2 
	GOTO        L_main16
	MOVF        PORTA+0, 0 
	XORLW       13
	BTFSC       STATUS+0, 2 
	GOTO        L_main17
	MOVF        PORTA+0, 0 
	XORLW       14
	BTFSC       STATUS+0, 2 
	GOTO        L_main18
	GOTO        L_main19
L_main3:
;caracteres15.c,81 :: 		}
	GOTO        L_main0
;caracteres15.c,82 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
