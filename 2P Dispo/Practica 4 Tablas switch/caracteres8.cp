#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 4 Tablas switch/caracteres8.c"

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
 PORTB = 0X76;
 break;

 case 1:
 PORTB = 0X5C;
 break;

 case 2:
 PORTB = 0X38;
 break;
 case 3:
 PORTB = 0X77;
 break;

 case 4:
 PORTB = 0X40;
 break;
 case 5:
 PORTB = 0X30;
 break;

 case 6:
 PORTB = 0X73;
 break;

 case 7:
 PORTB = 0X54;
 break;

 default:
 PORTB = 0X00;
 break;

 }
 }
}
