
_main:

;nombre_completo.c,1 :: 		void main()
;nombre_completo.c,4 :: 		ADCON0 = 0X00;
	CLRF        ADCON0+0 
;nombre_completo.c,5 :: 		ADCON1 = 0X0F;
	MOVLW       15
	MOVWF       ADCON1+0 
;nombre_completo.c,6 :: 		CMCON = 0X07;
	MOVLW       7
	MOVWF       CMCON+0 
;nombre_completo.c,9 :: 		TRISA = 0XFF;
	MOVLW       255
	MOVWF       TRISA+0 
;nombre_completo.c,10 :: 		TRISB = 0X00;
	CLRF        TRISB+0 
;nombre_completo.c,12 :: 		while(1)
L_main0:
;nombre_completo.c,14 :: 		switch(PORTA)
	GOTO        L_main2
;nombre_completo.c,16 :: 		case 0:
L_main4:
;nombre_completo.c,17 :: 		PORTB = 0b00001110; // J
	MOVLW       14
	MOVWF       PORTB+0 
;nombre_completo.c,18 :: 		break;
	GOTO        L_main3
;nombre_completo.c,20 :: 		case 1:
L_main5:
;nombre_completo.c,21 :: 		PORTB = 0X5C; // O
	MOVLW       92
	MOVWF       PORTB+0 
;nombre_completo.c,22 :: 		break;
	GOTO        L_main3
;nombre_completo.c,24 :: 		case 2:
L_main6:
;nombre_completo.c,25 :: 		PORTB = 0X76; // H
	MOVLW       118
	MOVWF       PORTB+0 
;nombre_completo.c,26 :: 		break;
	GOTO        L_main3
;nombre_completo.c,28 :: 		case 3:
L_main7:
;nombre_completo.c,29 :: 		PORTB = 0X77; // A
	MOVLW       119
	MOVWF       PORTB+0 
;nombre_completo.c,30 :: 		break;
	GOTO        L_main3
;nombre_completo.c,32 :: 		case 4:
L_main8:
;nombre_completo.c,33 :: 		PORTB = 0X54; // N
	MOVLW       84
	MOVWF       PORTB+0 
;nombre_completo.c,34 :: 		break;
	GOTO        L_main3
;nombre_completo.c,36 :: 		case 5:
L_main9:
;nombre_completo.c,37 :: 		PORTB = 0X54; // N
	MOVLW       84
	MOVWF       PORTB+0 
;nombre_completo.c,38 :: 		break;
	GOTO        L_main3
;nombre_completo.c,40 :: 		case 6:
L_main10:
;nombre_completo.c,41 :: 		PORTB = 0X5E; // D
	MOVLW       94
	MOVWF       PORTB+0 
;nombre_completo.c,42 :: 		break;
	GOTO        L_main3
;nombre_completo.c,44 :: 		case 7:
L_main11:
;nombre_completo.c,45 :: 		PORTB = 0X77; // A
	MOVLW       119
	MOVWF       PORTB+0 
;nombre_completo.c,46 :: 		break;
	GOTO        L_main3
;nombre_completo.c,48 :: 		case 8:
L_main12:
;nombre_completo.c,49 :: 		PORTB = 0X1C; // V
	MOVLW       28
	MOVWF       PORTB+0 
;nombre_completo.c,50 :: 		break;
	GOTO        L_main3
;nombre_completo.c,52 :: 		case 9:
L_main13:
;nombre_completo.c,53 :: 		PORTB = 0X04; // I
	MOVLW       4
	MOVWF       PORTB+0 
;nombre_completo.c,54 :: 		break;
	GOTO        L_main3
;nombre_completo.c,56 :: 		case 10:
L_main14:
;nombre_completo.c,57 :: 		PORTB = 0X5E; // D
	MOVLW       94
	MOVWF       PORTB+0 
;nombre_completo.c,58 :: 		break;
	GOTO        L_main3
;nombre_completo.c,60 :: 		case 11:
L_main15:
;nombre_completo.c,61 :: 		PORTB = 0X67; // Q
	MOVLW       103
	MOVWF       PORTB+0 
;nombre_completo.c,62 :: 		break;
	GOTO        L_main3
;nombre_completo.c,64 :: 		case 12:
L_main16:
;nombre_completo.c,65 :: 		PORTB = 0X1C; // U
	MOVLW       28
	MOVWF       PORTB+0 
;nombre_completo.c,66 :: 		break;
	GOTO        L_main3
;nombre_completo.c,68 :: 		case 13:
L_main17:
;nombre_completo.c,69 :: 		PORTB = 0X04; // I
	MOVLW       4
	MOVWF       PORTB+0 
;nombre_completo.c,70 :: 		break;
	GOTO        L_main3
;nombre_completo.c,72 :: 		case 14:
L_main18:
;nombre_completo.c,73 :: 		PORTB = 0X50; // R
	MOVLW       80
	MOVWF       PORTB+0 
;nombre_completo.c,74 :: 		break;
	GOTO        L_main3
;nombre_completo.c,76 :: 		case 15:
L_main19:
;nombre_completo.c,77 :: 		PORTB = 0X04; // I
	MOVLW       4
	MOVWF       PORTB+0 
;nombre_completo.c,78 :: 		break;
	GOTO        L_main3
;nombre_completo.c,80 :: 		case 16:
L_main20:
;nombre_completo.c,81 :: 		PORTB = 0X54; // N
	MOVLW       84
	MOVWF       PORTB+0 
;nombre_completo.c,82 :: 		break;
	GOTO        L_main3
;nombre_completo.c,84 :: 		case 17:
L_main21:
;nombre_completo.c,85 :: 		PORTB = 0X5C; // O
	MOVLW       92
	MOVWF       PORTB+0 
;nombre_completo.c,86 :: 		break;
	GOTO        L_main3
;nombre_completo.c,88 :: 		case 18:
L_main22:
;nombre_completo.c,89 :: 		PORTB = 0X6F; // G
	MOVLW       111
	MOVWF       PORTB+0 
;nombre_completo.c,90 :: 		break;
	GOTO        L_main3
;nombre_completo.c,92 :: 		case 19:
L_main23:
;nombre_completo.c,93 :: 		PORTB = 0X5C; // O
	MOVLW       92
	MOVWF       PORTB+0 
;nombre_completo.c,94 :: 		break;
	GOTO        L_main3
;nombre_completo.c,96 :: 		case 20:
L_main24:
;nombre_completo.c,97 :: 		PORTB = 0X54; // N
	MOVLW       84
	MOVWF       PORTB+0 
;nombre_completo.c,98 :: 		break;
	GOTO        L_main3
;nombre_completo.c,100 :: 		case 21:
L_main25:
;nombre_completo.c,101 :: 		PORTB = 0X5B; // Z
	MOVLW       91
	MOVWF       PORTB+0 
;nombre_completo.c,102 :: 		break;
	GOTO        L_main3
;nombre_completo.c,104 :: 		case 22:
L_main26:
;nombre_completo.c,105 :: 		PORTB = 0X77; // A
	MOVLW       119
	MOVWF       PORTB+0 
;nombre_completo.c,106 :: 		break;
	GOTO        L_main3
;nombre_completo.c,108 :: 		case 23:
L_main27:
;nombre_completo.c,109 :: 		PORTB = 0X38; // L
	MOVLW       56
	MOVWF       PORTB+0 
;nombre_completo.c,110 :: 		break;
	GOTO        L_main3
;nombre_completo.c,112 :: 		case 24:
L_main28:
;nombre_completo.c,113 :: 		PORTB = 0X79; // E
	MOVLW       121
	MOVWF       PORTB+0 
;nombre_completo.c,114 :: 		break;
	GOTO        L_main3
;nombre_completo.c,116 :: 		case 25:
L_main29:
;nombre_completo.c,117 :: 		PORTB = 0X5B; // Z
	MOVLW       91
	MOVWF       PORTB+0 
;nombre_completo.c,118 :: 		break;
	GOTO        L_main3
;nombre_completo.c,120 :: 		default:
L_main30:
;nombre_completo.c,121 :: 		PORTB = 0X00;
	CLRF        PORTB+0 
;nombre_completo.c,122 :: 		break;
	GOTO        L_main3
;nombre_completo.c,123 :: 		}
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
	MOVF        PORTA+0, 0 
	XORLW       15
	BTFSC       STATUS+0, 2 
	GOTO        L_main19
	MOVF        PORTA+0, 0 
	XORLW       16
	BTFSC       STATUS+0, 2 
	GOTO        L_main20
	MOVF        PORTA+0, 0 
	XORLW       17
	BTFSC       STATUS+0, 2 
	GOTO        L_main21
	MOVF        PORTA+0, 0 
	XORLW       18
	BTFSC       STATUS+0, 2 
	GOTO        L_main22
	MOVF        PORTA+0, 0 
	XORLW       19
	BTFSC       STATUS+0, 2 
	GOTO        L_main23
	MOVF        PORTA+0, 0 
	XORLW       20
	BTFSC       STATUS+0, 2 
	GOTO        L_main24
	MOVF        PORTA+0, 0 
	XORLW       21
	BTFSC       STATUS+0, 2 
	GOTO        L_main25
	MOVF        PORTA+0, 0 
	XORLW       22
	BTFSC       STATUS+0, 2 
	GOTO        L_main26
	MOVF        PORTA+0, 0 
	XORLW       23
	BTFSC       STATUS+0, 2 
	GOTO        L_main27
	MOVF        PORTA+0, 0 
	XORLW       24
	BTFSC       STATUS+0, 2 
	GOTO        L_main28
	MOVF        PORTA+0, 0 
	XORLW       25
	BTFSC       STATUS+0, 2 
	GOTO        L_main29
	GOTO        L_main30
L_main3:
;nombre_completo.c,124 :: 		}
	GOTO        L_main0
;nombre_completo.c,125 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
