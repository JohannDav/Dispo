#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 3 Subrutinas de tiempo/subrutinas_tiempo_3seg.c"

void main()
{

 ADCON0 = 0b00001111;
 OSCCON = 0XFF;


 TRISB = 0X00;

 while(1)
 {
 PORTB = 0XFF;
 DELAY_MS (3000);
 PORTB = 0X00;
 DELAY_MS (3000);

 }


}
