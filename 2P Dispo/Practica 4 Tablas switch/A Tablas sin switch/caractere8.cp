#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 4 Tablas switch/A Tablas sin switch/caractere8.c"
const unsigned short DIGITOS [] =
{
 0X76,
 0X3F,
 0X38,
 0X77,
 0X40,
 0X30,
 0X73,
 0X54,
};

void main()
{

 ADCON0 = 0X00;
 ADCON1 = 0X0F;


 TRISB = 0;

 while (1)
 {
 unsigned short CONTADOR = 0;
 for (CONTADOR == 0; CONTADOR <= 7; CONTADOR ++)
 {
 PORTB = DIGITOS[CONTADOR];
 DELAY_MS (100);
 }
 }
}
