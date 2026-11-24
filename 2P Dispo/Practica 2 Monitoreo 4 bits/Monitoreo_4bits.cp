#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 2 Monitoreo 4 bits/Monitoreo_4bits.c"



void main()
{

 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 CMCON = 0X07;


 TRISA = 0XFF;
 TRISB = 0X00;
 TRISC = 0X00;
 TRISD = 0X00;
 TRISE = 0X00;

 while(1)
 {
 if(PORTA.F0 == 0 && PORTA.F1 == 1 && PORTA.F2 == 1 && PORTA.F3 == 1 && PORTA.F4 == 0 && PORTA.F5 == 1 && PORTA.F6 == 0)
 {
 PORTB = 0b00001101;

 }
 else
 {
 PORTB = 0b00001000;
 }

 }

}
