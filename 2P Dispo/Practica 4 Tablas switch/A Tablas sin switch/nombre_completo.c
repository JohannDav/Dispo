const unsigned short DIGITOS [] =
{
 0X0E, // J
 0X5C, // O
 0X76, // H
 0X77, // A
 0X54, // N
 0X54, // N
 0X5E, // D
 0X77, // A
 0X1C, // V
 0X04, // I
 0X5E, // D
 0X67, // Q
 0X1C, // U
 0X04, // I
 0X50, // R
 0X04, // I
 0X54, // N
 0X5C, // O
 0X6F, // G
 0X5C, // O
 0X54, // N
 0X5B, // Z
 0X77, // A
 0X38, // L
 0X79, // E
 0X5B, // Z
};

void main() 
{
 // Configuracion de registros
 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 
 //Config de puertos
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