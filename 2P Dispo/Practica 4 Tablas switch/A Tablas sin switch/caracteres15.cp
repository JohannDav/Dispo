#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 4 Tablas switch/A Tablas sin switch/caracteres15.c"
const unsigned short DIGITOS [] =
{
 0X76,
 0X5C,
 0X54,
 0X79,
 0X66,
 0X58,
 0X5C,
 0X54,
 0X3E,
 0X73,
 0X06,
 0X06,
 0X39,
 0X6D,
 0X77,
};

void main()
{

 ADCON0 = 0X00;
 ADCON1 = 0X0F;


 TRISB = 0X00;

 while(1)
 {
 unsigned short CONTADOR = 0;
 for (CONTADOR == 0; CONTADOR <= 14; CONTADOR ++)
 {
 PORTB = DIGITOS[CONTADOR];
 DELAY_MS (100);
 }

 }

}
