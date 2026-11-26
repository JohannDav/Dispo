#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 4 Tablas switch/A Tablas sin switch/nombre_completo.c"
const unsigned short DIGITOS [] =
{
 0X0E,
 0X5C,
 0X76,
 0X77,
 0X54,
 0X54,
 0X5E,
 0X77,
 0X1C,
 0X04,
 0X5E,
 0X67,
 0X1C,
 0X04,
 0X50,
 0X04,
 0X54,
 0X5C,
 0X6F,
 0X5C,
 0X54,
 0X5B,
 0X77,
 0X38,
 0X79,
 0X5B,
};

void main()
{

 ADCON0 = 0X00;
 ADCON1 = 0X0F;


 TRISB = 0X00;

 while(1)
 {
 unsigned short CONTADOR = 0;
 for(CONTADOR = 0; CONTADOR <= 25; CONTADOR ++)
 {
 PORTB = DIGITOS[CONTADOR];
 DELAY_MS (100);
 }
 }

}
