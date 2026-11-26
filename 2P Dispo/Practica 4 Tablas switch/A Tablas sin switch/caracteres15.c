const unsigned short DIGITOS [] =
{
 0X76, // H
 0X5C, // O
 0X54, // N
 0X79, // E
 0X66, // Y
 0X58, // C
 0X5C, // O
 0X54, // N
 0X3E, // U
 0X73, // P
 0X06, // I
 0X06, // I
 0X39, // C
 0X6D, // S
 0X77, // A
};

void main() 
{
 // Configuracion de registros
 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 
 //Configuracin de puertos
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