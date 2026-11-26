const unsigned short DIGITOS [] =
{
 0X76, // H
 0X3F, // O
 0X38, // L
 0X77, // A
 0X40, // -
 0X30, // I
 0X73, // P
 0X54, // N
};

void main()
{
 //Configuracion de registros
 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 
 //Configuracion de puertos
 TRISB = 0;
 
 while (1)
 {
  unsigned short CONTADOR = 0;
  for (CONTADOR == 0; CONTADOR <= 7; CONTADOR ++)
  {
   PORTB = DIGITOS[CONTADOR];
   DELAY_MS (100);
  } //F for
 }//F w
}//F MAin