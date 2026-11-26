#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 4 Tablas switch/nombre_completo.c"
void main()
{

 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 CMCON = 0X07;


 TRISA = 0XFF;
 TRISB = 0X00;

 while(1)
 {
 switch(PORTA)
 {
 case 0:
 PORTB = 0b00001110;
 break;

 case 1:
 PORTB = 0X5C;
 break;

 case 2:
 PORTB = 0X76;
 break;

 case 3:
 PORTB = 0X77;
 break;

 case 4:
 PORTB = 0X54;
 break;

 case 5:
 PORTB = 0X54;
 break;

 case 6:
 PORTB = 0X5E;
 break;

 case 7:
 PORTB = 0X77;
 break;

 case 8:
 PORTB = 0X1C;
 break;

 case 9:
 PORTB = 0X04;
 break;

 case 10:
 PORTB = 0X5E;
 break;

 case 11:
 PORTB = 0X67;
 break;

 case 12:
 PORTB = 0X1C;
 break;

 case 13:
 PORTB = 0X04;
 break;

 case 14:
 PORTB = 0X50;
 break;

 case 15:
 PORTB = 0X04;
 break;

 case 16:
 PORTB = 0X54;
 break;

 case 17:
 PORTB = 0X5C;
 break;

 case 18:
 PORTB = 0X6F;
 break;

 case 19:
 PORTB = 0X5C;
 break;

 case 20:
 PORTB = 0X54;
 break;

 case 21:
 PORTB = 0X5B;
 break;

 case 22:
 PORTB = 0X77;
 break;

 case 23:
 PORTB = 0X38;
 break;

 case 24:
 PORTB = 0X79;
 break;

 case 25:
 PORTB = 0X5B;
 break;

 default:
 PORTB = 0X00;
 break;
 }
 }
}
